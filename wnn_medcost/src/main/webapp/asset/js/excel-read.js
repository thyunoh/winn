/* 엑셀을 백그라운드(Web Worker)에서 읽는다 — 큰 파일에서 「응답 없는 페이지」가 뜨지 않게. (2026-12-14)
 * 쓰는 화면 = base/sugacd.jsp · base/disecd.jsp.  워커 본체 = 같은 폴더 excel-read-worker.js
 *
 *   var h = wnnExcelRead(file, {
 *     sheets  : function(list, pick, cancel) {}  // list=[{name,rows}] (rows=null 이면 줄 수 모름) · pick(이름 배열 | null=자료 있는 첫 시트) · cancel()
 *     progress: function(text, pct) {},          // pct = 막대 위치(0~60). 그 뒤(60~100)는 화면이 줄 수로 채운다
 *     header  : function(headers, total, info) {},   // info = { list:[{name,cnt}], skipped:[], diff:[] }
 *     rows    : function(rows) {},                   // 3,000줄씩 여러 번 — 칸은 전부 글자
 *     done    : function() {},
 *     empty   : function() {},                       // 자료 없음
 *     error   : function(message) {},
 *     fallback: function() {}                        // 워커를 못 쓰는 환경 — 화면이 종전 방식으로 읽는다
 *   });
 *   돌려주는 값 : 시작했으면 { cancel() }, 워커를 아예 못 만들면 null (그때는 fallback 을 부르지 않는다 — 부른 쪽이 바로 종전 방식으로)
 *
 * ★xlsx 라이브러리 주소는 화면이 이미 싣고 있는 script 태그에서 가져온다(주소를 두 군데 적지 않는다).
 */
(function () {
	'use strict';
	var me = document.currentScript && document.currentScript.src;
	var WORKER_URL = me ? me.replace(/excel-read\.js(\?.*)?$/, 'excel-read-worker.js$1') : '/asset/js/excel-read-worker.js';

	function xlsxUrl() {
		var tags = document.querySelectorAll('script[src]');
		for (var i = 0; i < tags.length; i++) {
			if (/xlsx(\.full)?(\.min)?\.js/i.test(tags[i].src)) return tags[i].src;
		}
		return '';
	}

	window.wnnExcelRead = function (file, cb) {
		cb = cb || {};
		var url = xlsxUrl();
		if (!window.Worker || !url || !file) return null;
		var worker;
		try { worker = new Worker(WORKER_URL); } catch (e) { return null; }

		var opened = false, ended = false, tick = null;
		function stopTick() { if (tick) { clearInterval(tick); tick = null; } }
		function end() { stopTick(); if (!ended) { ended = true; try { worker.terminate(); } catch (e) {} } }
		function call(name, a, b, c) { if (typeof cb[name] === 'function') cb[name](a, b, c); }

		/* ★파일을 여는 단계는 라이브러리가 진행률을 알려 주지 않는다. 멈춘 것처럼 보이지 않게
		   「경과 시간」을 적고, 막대는 파일 크기로 어림한 시간에 맞춰 5% → 45% 로 점점 느리게 다가간다
		   (어림이 틀려도 45% 를 넘지 않고, 멈추지도 않는다). */
		var mb = (file.size || 0) / 1048576;
		function startTick(label, from, to, est) {
			stopTick();
			var t0 = Date.now();
			var once = function () {
				var sec = (Date.now() - t0) / 1000;
				var pct = from + (to - from) * (1 - Math.exp(-sec / est));
				call('progress', label + ' ' + Math.floor(sec) + '초 경과' + (mb >= 1 ? ' (' + mb.toFixed(1) + 'MB)' : ''), Math.round(pct));
			};
			tick = setInterval(once, 500); once();
		}
		// 두 단계 : ①시트 목록(첫 줄만 읽음 — 짧다) 5→15%  ②고른 시트 읽기(가장 길다) 15→45%
		startTick('시트 목록 확인 중...', 5, 15, Math.max(2, mb * 0.3));

		worker.onmessage = function (e) {
			if (ended) return;
			var d = e.data || {};
			if (d.type === 'sheets') {
				opened = true; stopTick();
				call('progress', '시트 목록 확인', 15);
				call('sheets', d.sheets,
					function (names) { if (!ended) worker.postMessage({ cmd: 'parse', names: names || null }); },
					end);
			}
			else if (d.type === 'reading')  startTick('시트 읽는 중...', 15, 45, Math.max(3, mb * 0.6));
			else if (d.type === 'progress') { stopTick(); call('progress', d.text, Math.round(45 + 15 * (d.frac || 0))); }   // 변환 = 45~60%
			else if (d.type === 'header')   call('header', d.headers, d.total, d.info);
			else if (d.type === 'rows')     call('rows', d.rows);
			else if (d.type === 'done')     { end(); call('done'); }
			else if (d.type === 'empty')    { end(); call('empty'); }
			else if (d.type === 'error') {
				end();
				// 열기도 전에 죽었으면(라이브러리를 못 받음 등) 종전 방식으로 넘긴다
				if (!opened && d.stage === 'open' && /importScripts|NetworkError|load/i.test(d.message || '')) call('fallback');
				else call('error', d.message || '엑셀을 읽지 못했습니다.');
			}
		};
		worker.onerror = function (ev) {
			if (ended) return;
			end();
			if (ev && ev.preventDefault) ev.preventDefault();
			if (!opened) call('fallback'); else call('error', (ev && ev.message) || '엑셀을 읽지 못했습니다.');
		};

		var fr = new FileReader();
		fr.onload = function (ev) {
			if (ended) return;
			var buf = ev.target.result;
			worker.postMessage({ cmd: 'open', xlsxUrl: url, buf: buf }, [buf]);
		};
		fr.onerror = function () { end(); call('error', '파일을 읽지 못했습니다.'); };
		fr.readAsArrayBuffer(file);

		return { cancel: end };
	};
})();

/* 미리보기 표(DataTables)에 수십만 줄을 통째로 넘기지 않기 위한 「로컬 자료 공급기」. (2026-12-14)
 *   표는 serverSide 방식으로 그 쪽(50줄)만 달라고 하고, 쪽 나누기·검색·정렬은 여기서 배열에 대고 한다.
 *   → 표를 만들 때 줄 수만큼 훑던 일(12만 줄 1.5초, 44만 줄 6초쯤)이 없어진다.
 *
 *   $('#t').DataTable({ serverSide:true, ajax: wnnExcelLocalAjax(function(){ return rows; }, function(){ return headers; }, 2), ... })
 *     rows    = [{머리글:값,…}]   headers = 머리글 배열   colOffset = 자료 열 앞에 붙은 열 수(체크·No = 2)
 *   검색 = 띄어 쓴 낱말이 모두 들어 있는 줄(대소문자 무시) · 열 검색도 같다 · 정렬 = 숫자끼리는 숫자로.
 */
window.wnnExcelLocalAjax = function (getRows, getHeaders, colOffset) {
	var cache = { key: null, rows: null, idx: null };
	function words(v) { return String(v || '').toLowerCase().split(/\s+/).filter(function (w) { return w; }); }
	function hit(text, ws) {
		for (var i = 0; i < ws.length; i++) { if (text.indexOf(ws[i]) < 0) return false; }
		return true;
	}
	return function (d, callback) {
		var rows = getRows() || [], headers = getHeaders() || [];
		var gw = words(d.search && d.search.value), cs = [];
		for (var c = 0; c < (d.columns || []).length; c++) {
			var w = words(d.columns[c].search && d.columns[c].search.value);
			if (w.length && headers[c - colOffset] !== undefined) cs.push({ h: headers[c - colOffset], w: w });
		}
		var ord = (d.order && d.order[0]) ? d.order[0] : null;
		var oh = ord ? headers[ord.column - colOffset] : undefined;
		var key = JSON.stringify([gw, cs, oh, ord && ord.dir, rows.length]);
		if (cache.key !== key || cache.rows !== rows) {
			var idx = [], i, j;
			if (!gw.length && !cs.length) {
				for (i = 0; i < rows.length; i++) idx.push(i);
			} else {
				for (i = 0; i < rows.length; i++) {
					var r = rows[i], ok = true;
					for (j = 0; j < cs.length && ok; j++) ok = hit(String(r[cs[j].h] == null ? '' : r[cs[j].h]).toLowerCase(), cs[j].w);
					if (ok && gw.length) {
						var all = '';
						for (j = 0; j < headers.length; j++) all += (r[headers[j]] == null ? '' : r[headers[j]]) + '\u0001';
						ok = hit(all.toLowerCase(), gw);
					}
					if (ok) idx.push(i);
				}
			}
			if (oh !== undefined) {
				var sign = ord.dir === 'desc' ? -1 : 1;
				idx.sort(function (a, b) {
					var x = rows[a][oh], y = rows[b][oh];
					x = x == null ? '' : x; y = y == null ? '' : y;
					if (x === y) return a - b;
					if (x === '') return 1;           // 빈 값은 늘 뒤로
					if (y === '') return -1;
					var nx = +x, ny = +y;
					if (nx === nx && ny === ny) return (nx - ny) * sign || (a - b);
					return (x < y ? -1 : 1) * sign;
				});
			}
			cache = { key: key, rows: rows, idx: idx };
		}
		var start = d.start || 0, len = (d.length == null || d.length < 0) ? cache.idx.length : d.length;
		var page = [];
		for (var p = start; p < Math.min(start + len, cache.idx.length); p++) page.push(rows[cache.idx[p]]);
		callback({ draw: d.draw, recordsTotal: rows.length, recordsFiltered: cache.idx.length, data: page });
	};
};
