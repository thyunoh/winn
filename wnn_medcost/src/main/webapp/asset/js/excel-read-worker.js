/* 엑셀 읽기 워커 — 화면(메인 스레드)을 멈추지 않고 xlsx 를 읽는다. (2026-12-14)
 * 부르는 쪽 = asset/js/excel-read.js 의 wnnExcelRead().  쓰는 화면 = base/sugacd.jsp · base/disecd.jsp
 *
 * 받는 것
 *   { cmd:'open',  xlsxUrl, buf }   파일을 연다 → { type:'sheets', sheets:[{name, rows}] }
 *   { cmd:'parse', names }          names = 시트 이름 배열(여러 개면 1행 머리글 이름으로 합침) · null = 자료 있는 첫 시트
 * 보내는 것
 *   { type:'reading', names }                 고른 시트를 읽기 시작(이 단계는 진행률을 못 준다 — 화면이 경과 시간으로 표시)
 *   { type:'progress', text, frac }          frac = 변환 단계 안에서의 진행(0~1)
 *   { type:'header', headers, total, info }   info = { list:[{name,cnt}], skipped:[], diff:[] }
 *   { type:'rows', rows }                     ROWS_PER_MSG 줄씩 — 칸은 전부 글자(날짜는 yyyy-mm-dd, 앞뒤 공백 뗌)
 *   { type:'done' } · { type:'empty' } · { type:'error', message }
 *
 * ★줄을 한 번에 보내지 않는 까닭 : 메시지를 받는 쪽(화면)이 풀어내는 동안은 화면이 멈춘다.
 *   수십만 줄을 한 덩어리로 보내면 워커로 옮긴 보람이 없다.
 */
var ROWS_PER_MSG = 3000;
var STEP = 20000;          // 시트 변환을 끊는 단위(줄)
var wb = null;
var fileBuf = null;        // 파일 바이트 — 시트를 고른 뒤 그 시트만 다시 읽는다
var firstSheet = null;     // 자료가 있는 첫 시트(시트를 안 고를 때)

/* ★빠르게 읽기 (2026-12-14) — 80MB 파일이 여는 데만 1분 넘게 걸렸다.
 *   ① 열 때는 시트마다 「첫 줄만」 읽는다(sheetRows:1) → 시트 이름과 줄 수(!fullref)만 얻는다. 전체의 1/4 시간.
 *   ② 고른 시트만 전부 읽는다(sheets:[…]) — 안 고른 시트는 건너뛴다.
 *   ③ 화면 표시용 글자(.w)·수식·서식 글자는 만들지 않는다 — 우리는 값(.v)만 쓴다(결과는 같고 약 20% 빠르다).
 */
var FAST = { cellText: false, cellFormula: false, cellHTML: false };
function opt(extra) {
	var o = { type: 'array', dense: true, cellDates: true }, k;
	for (k in FAST) o[k] = FAST[k];
	for (k in extra) o[k] = extra[k];
	return o;
}

function fixRef(ws) {
	if (ws && !ws['!ref'] && ws['!data'] && ws['!data'].length > 0) {
		ws['!ref'] = XLSX.utils.encode_range({ s: { r: 0, c: 0 }, e: { r: ws['!data'].length - 1, c: (ws['!data'][0] || []).length - 1 } });
	}
	return ws;
}

function rowCount(ws) {
	try {
		if (ws && ws['!data']) return ws['!data'].length;
		if (ws && ws['!ref']) return XLSX.utils.decode_range(ws['!ref']).e.r + 1;
	} catch (e) {}
	return 0;
}

function cellStr(v) {
	if (v === undefined || v === null || v === '') return '';
	if (v instanceof Date) {
		if (isNaN(v.getTime())) return '';
		return v.getFullYear() + '-' + ('0' + (v.getMonth() + 1)).slice(-2) + '-' + ('0' + v.getDate()).slice(-2);
	}
	return (typeof v === 'string') ? v.trim() : String(v).trim();
}

function hasData(row) {
	for (var c = 0; c < row.length; c++) {
		if (row[c] !== '' && row[c] !== null && row[c] !== undefined) return true;
	}
	return false;
}

function parse(names) {
	if (!fileBuf) { postMessage({ type: 'error', message: '파일이 열려 있지 않습니다.' }); return; }
	if (!names || !names.length) {
		if (!firstSheet) { postMessage({ type: 'empty' }); return; }
		names = [firstSheet];
	}
	// 고른 시트만 전부 읽는다
	postMessage({ type: 'reading', names: names });
	wb = XLSX.read(fileBuf, opt({ sheets: names }));
	fileBuf = null;

	var headers = null, out = [], info = [], skipped = [], diff = [];
	for (var ni = 0; ni < names.length; ni++) {
		var nm = names[ni];
		var ws = fixRef(wb.Sheets[nm]);
		if (!ws || !ws['!ref']) { skipped.push(nm); continue; }
		// 한 번에 바꾸면 그동안 진행률을 알릴 길이 없다 — STEP 줄씩 끊어서 바꾸고 그때마다 알린다
		var label = nm + ' 시트 변환 중...' + (names.length > 1 ? ' (' + (ni + 1) + ' / ' + names.length + ')' : '');
		var rg = XLSX.utils.decode_range(ws['!ref']);
		var allRows = rg.e.r - rg.s.r + 1, jd = [];
		postMessage({ type: 'progress', text: label, frac: ni / names.length });
		for (var r0 = rg.s.r; r0 <= rg.e.r; r0 += STEP) {
			var partJ = XLSX.utils.sheet_to_json(ws, { header: 1, defval: '', blankrows: true,
				range: { s: { r: r0, c: rg.s.c }, e: { r: Math.min(r0 + STEP - 1, rg.e.r), c: rg.e.c } } });
			for (var pj = 0; pj < partJ.length; pj++) jd.push(partJ[pj]);
			var doneRows = Math.min(r0 + STEP - rg.s.r, allRows);
			postMessage({ type: 'progress', frac: (ni + doneRows / allRows) / names.length,
				text: label + ' ' + doneRows.toLocaleString() + ' / ' + allRows.toLocaleString() + '줄' });
		}
		wb.Sheets[nm] = null; ws = null;
		if (!jd.length) { skipped.push(nm); continue; }

		var hdr = jd[0].map(function (h) { return String(h).trim(); });
		var map = null;               // null = 첫 시트(열 자리 그대로)
		if (!headers) {
			headers = hdr.slice();
		} else {
			map = []; var used = {}, added = false;
			for (var hj = 0; hj < hdr.length; hj++) {
				if (hdr[hj] === '') { map[hj] = -1; continue; }
				var idx = headers.indexOf(hdr[hj]);
				while (idx >= 0 && used[idx]) idx = headers.indexOf(hdr[hj], idx + 1);   // 같은 이름 머리글이 둘이면 다음 자리
				if (idx < 0) { headers.push(hdr[hj]); idx = headers.length - 1; added = true; }
				used[idx] = true; map[hj] = idx;
			}
			if (added) diff.push(nm);
		}

		var cnt = 0;
		for (var ri = 1; ri < jd.length; ri++) {
			var src = jd[ri];
			jd[ri] = null;
			if (!src || !hasData(src)) continue;
			var row = [];
			if (map) {
				for (var mj = 0; mj < src.length; mj++) { if (map[mj] >= 0) row[map[mj]] = cellStr(src[mj]); }
			} else {
				for (var cj = 0; cj < src.length; cj++) row[cj] = cellStr(src[cj]);
			}
			out.push(row); cnt++;
		}
		jd = null;
		if (cnt === 0) skipped.push(nm); else info.push({ name: nm, cnt: cnt });
	}
	wb = null;

	if (!headers || !out.length) { postMessage({ type: 'empty' }); return; }

	// 줄마다 칸 수를 머리글에 맞춘다(빈 자리는 '')
	var hl = headers.length;
	postMessage({ type: 'header', headers: headers, total: out.length, info: { list: info, skipped: skipped, diff: diff } });
	for (var p = 0; p < out.length; p += ROWS_PER_MSG) {
		var part = out.slice(p, p + ROWS_PER_MSG);
		for (var k = 0; k < part.length; k++) {
			var r = part[k];
			for (var c = 0; c < hl; c++) { if (r[c] === undefined) r[c] = ''; }
		}
		postMessage({ type: 'rows', rows: part });
	}
	postMessage({ type: 'done' });
}

onmessage = function (e) {
	var d = e.data || {};
	try {
		if (d.cmd === 'open') {
			importScripts(d.xlsxUrl);
			fileBuf = new Uint8Array(d.buf);
			var light = XLSX.read(fileBuf, opt({ sheetRows: 1 }));     // 시트마다 첫 줄만
			firstSheet = null;
			var sheets = light.SheetNames.map(function (n) {
				var w = light.Sheets[n], rows = null;                    // null = 줄 수 모름
				if (w && w['!fullref']) { try { rows = Math.max(0, XLSX.utils.decode_range(w['!fullref']).e.r); } catch (e1) {} }
				else if (!w || !w['!ref']) rows = 0;
				if (!firstSheet && w && w['!ref']) firstSheet = n;
				return { name: n, rows: rows };
			});
			light = null;
			postMessage({ type: 'sheets', sheets: sheets });
		} else if (d.cmd === 'parse') {
			parse(d.names);
		}
	} catch (ex) {
		postMessage({ type: 'error', message: (ex && ex.message) ? ex.message : String(ex), stage: d.cmd });
	}
};
