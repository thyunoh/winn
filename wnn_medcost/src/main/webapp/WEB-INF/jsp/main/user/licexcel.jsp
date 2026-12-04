<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  인력신고현황 엑셀 업로드 — 2026-12-04 재구성 (요청 "다른 업로드 화면 구성에 맞게, 내용 파악해서")
    · 화면 구성 = 샘파일 업로드 현황(uploadStat.jsp)과 같다 : 머리 · 조건 띠 · 흰 카드 · DataTables(복사/엑셀/출력).
    · 요양기관 = 쿠키 s_hospid 만 쓴다(상단 [병원검색]으로 고른 병원). 업로드·현황·저장이 모두 이 병원 것이다.
        ★화면에서 병원을 고르는 칸은 두지 않는다 — 올리는 병원이 화면에서 바뀌면 자료가 엉뚱한 병원으로 간다.
    · 현황 = /user/licnumList.do 가 돌려주는 TBL_LICENSE_MST(저장된 인력 명단). 업로드 저장도 같은 표에 쌓인다.
        → 저장 뒤 현황을 새로 읽어 방금 올린 인력이 바로 보인다(예전에는 안 보였다).
    · 주민번호는 앞 6자리만 보인다(현황·복사·엑셀·출력 모두).
    · 알림은 ui-message(_alertBox/_confirmBox). 미리보기 서버 : /user/previewExcel.do · 저장 : /user/CellsaveExcelData.do
    · 열(th) 은 아래 COLS 에서 만들어 붙인다 — 머리와 열 수가 어긋나 그리드가 죽는 일이 없다.
--%>

<link href="/css/winmc/style_comm.css?v=126" rel="stylesheet">
<style>
  #lxWrap{ color:#28323c; }
  #lxWrap .lx-head{ display:flex; align-items:center; gap:8px; margin-bottom:10px; }
  #lxWrap .lx-title{ display:flex; align-items:center; gap:8px; font-size:17px; font-weight:800; color:#1f2a30; }
  #lxWrap .lx-dot{ width:10px; height:10px; border-radius:50%; background:linear-gradient(135deg,#1f5a4b,#2a7665); }
  #lxWrap .lx-role{ font-size:11px; font-weight:700; color:#fff; background:linear-gradient(135deg,#1f5a4b,#2a7665);
                    padding:3px 9px; border-radius:20px; }
  /* 조건 띠 — 샘파일 업로드 현황의 검색 바와 같은 모양 */
  #lxWrap .lx-bar{ display:flex; flex-wrap:wrap; align-items:center; gap:8px; padding:10px 12px; background:#fff;
    border:1px solid #e2e7ea; border-left:4px solid #2a7665; border-radius:8px; box-shadow:0 2px 6px rgba(16,22,29,.05); margin-bottom:12px; }
  #lxWrap .lx-bar label{ font-size:12.5px; font-weight:800; color:#54636c; margin:0; white-space:nowrap; }
  #lxWrap .lx-hosp{ display:inline-flex; align-items:center; height:32px; box-sizing:border-box; padding:0 10px; min-width:200px;
    border:1px solid #d5dbdf; border-radius:6px; background:#f7f9fa; color:#1f2a30; font-size:13px; font-weight:800; }
  #lxWrap .lx-hosp.empty{ color:#b45309; background:#fff7ed; border-color:#f5d0a0; font-weight:700; }
  #lxWrap .lx-note{ margin-left:auto; font-size:12px; font-weight:700; color:#8b979e; }
  #lxWrap .lx-btn{ display:inline-flex; align-items:center; height:32px; box-sizing:border-box; font-family:inherit; font-size:13px;
    font-weight:800; cursor:pointer; padding:0 14px; border-radius:6px; border:1px solid transparent; background:#2a7665; color:#fff; }
  #lxWrap .lx-btn:hover{ background:#1f5a4b; }
  #lxWrap .lx-btn.ghost{ background:#fff; color:#1f5a4b; border-color:#b9cfc8; }
  #lxWrap .lx-btn.ghost:hover{ background:#eaf5f1; }
  #lxWrap .lx-btn:disabled{ background:#c9d3d8; border-color:#c9d3d8; cursor:not-allowed; }
  /* 흰 카드 — 업로드 / 현황 */
  #lxWrap .lx-card{ background:#fff; border:1px solid #e2e7ea; border-radius:8px; box-shadow:0 2px 6px rgba(16,22,29,.05);
    padding:12px 14px; margin-bottom:12px; }
  #lxWrap .lx-card-h{ display:flex; align-items:center; gap:8px; margin-bottom:8px; font-size:14px; font-weight:800; color:#1f2a30; }
  #lxWrap .lx-card-h .lx-count{ margin-left:auto; font-size:12.5px; font-weight:800; color:#1f5a4b; }
  #lxWrap .lx-upload{ display:flex; align-items:center; flex-wrap:wrap; gap:8px; }
  #lxWrap .lx-upload input[type=file]{ font-size:13px; padding:5px 10px; border:1px dashed #adb5bd; border-radius:6px; background:#fff; }
  #lxWrap .lx-upload .lx-hint{ font-size:12px; font-weight:700; color:#8b979e; }
  #lxWrap .lx-warn{ font-size:12.5px; font-weight:800; color:#b45309; background:#fff7ed; border:1px solid #f5d0a0;
    border-radius:6px; padding:6px 10px; margin-bottom:10px; }
  /* 미리보기 — 검증 결과 */
  #lxPreview{ margin-top:12px; }
  .valid-box{ padding:12px 14px; border-radius:8px; font-size:13px; margin-bottom:12px; }
  .valid-box.success{ border:1px solid #b7e4c7; background:linear-gradient(135deg,#d4edda,#e8f5e9); }
  .valid-box.warning{ border:1px solid #f5c6cb; background:linear-gradient(135deg,#fff3cd,#fff8e1); }
  .valid-summary{ font-weight:700; font-size:14px; margin-bottom:8px; display:flex; align-items:center; gap:8px; }
  .valid-summary.pass{ color:#155724; } .valid-summary.fail{ color:#856404; }
  .badge-col{ display:inline-block; padding:3px 12px; border-radius:14px; font-size:11px; font-weight:600; margin:2px 3px; }
  .badge-col.match{ background:#28a745; color:#fff; } .badge-col.mismatch{ background:#dc3545; color:#fff; }
  .missing-info{ color:#dc3545; font-size:12px; margin-top:8px; padding-top:8px; border-top:1px dashed #f5c6cb; }
  .data-count-bar{ display:flex; justify-content:space-between; align-items:center; padding:7px 12px; background:#f8f9fa;
    border-radius:6px; margin-bottom:8px; font-size:13px; color:#495057; }
  .data-count-bar .count{ font-weight:800; color:#1f5a4b; }
  .close-preview-btn{ background:none; border:1px solid #dee2e6; border-radius:4px; padding:1px 9px; font-size:15px; color:#8b979e; cursor:pointer; line-height:1; }
  .close-preview-btn:hover{ background:#fee2e2; border-color:#f87171; color:#ef4444; }
  .table-scroll-wrapper{ overflow:auto; max-height:360px; border:1px solid #e2e8f0; border-radius:8px; }
  .table-scroll-wrapper table{ border-collapse:collapse; width:max-content; white-space:nowrap; font-size:13px; }
  .table-scroll-wrapper thead th{ border:1px solid #cbd5e1; padding:7px 12px; position:sticky; top:0; z-index:2; text-align:center; font-weight:700; font-size:12px; }
  .table-scroll-wrapper thead th.col-valid{ background:#d1fae5; color:#065f46; border-bottom:2px solid #34d399; }
  .table-scroll-wrapper thead th.col-invalid{ background:#fee2e2; color:#991b1b; border-bottom:2px solid #f87171; }
  .table-scroll-wrapper thead th.col-default{ background:#f1f5f9; color:#475569; }
  .table-scroll-wrapper tbody td{ border:1px solid #e2e8f0; padding:5px 10px; text-align:center; color:#374151; }
  .table-scroll-wrapper tbody td.cell-warn{ background:#fffbeb; }
  .loading-overlay{ display:flex; align-items:center; justify-content:center; gap:10px; padding:30px; color:#1f5a4b; font-size:14px; font-weight:700; }
  .spinner{ width:18px; height:18px; border:3px solid #d1e7df; border-top-color:#2a7665; border-radius:50%; animation:lxSpin .7s linear infinite; }
  @keyframes lxSpin{ to{ transform:rotate(360deg); } }
  /* 현황 그리드 — 샘파일 업로드 현황과 같은 흰 바탕·행 높이 */
  #lxTable_wrapper{ background:#fff; border:1px solid #e2e7ea; border-radius:8px; padding:8px 10px 4px; }
  #lxTable_wrapper div.dataTables_scrollBody, #lxTable_wrapper div.dt-scroll-body,
  #lxTable_wrapper div.dt-scroll-head, #lxTable tbody tr{ background:#fff; }
  #lxTable td.name{ font-weight:800; color:#1f5a4b; }
  #lxTable td.num{ text-align:right; }
</style>

<div class="dashboard-wrapper">
  <div class="container-fluid dashboard-content" style="padding-bottom:8px;">
    <div id="lxWrap">

      <div class="lx-head">
        <span class="lx-title"><span class="lx-dot"></span>인력신고현황 엑셀 업로드</span>
        <span class="lx-role" id="lxRole" style="display:none;">위너넷</span>
      </div>

      <div class="lx-bar">
        <label>요양기관기호</label>
        <span class="lx-hosp" id="lxHospCd">-</span>
        <label style="margin-left:6px;">병원명</label>
        <span class="lx-hosp" id="lxHospNm" style="min-width:200px;">-</span>
        <span class="lx-note">병원은 상단 [병원검색]에서 고릅니다 · 고르면 아래 자료가 그 병원 것으로 바뀝니다</span>
      </div>

      <div class="lx-card">
        <div class="lx-card-h">① 엑셀 올리기</div>
        <div id="lxWarn" class="lx-warn" style="display:none;">요양기관이 선택되지 않았습니다. 상단 [병원검색]에서 병원을 먼저 고르세요.</div>
        <form id="lxForm" class="lx-upload" autocomplete="off">
          <input type="file" id="lxFile" name="excelFile" accept=".xls,.xlsx">
          <button type="submit" class="lx-btn" id="lxPreviewBtn">🔍 미리보기</button>
          <button type="button" class="lx-btn" id="lxSave" style="display:none;">💾 자료 저장</button>
          <span class="lx-hint">의사·간호사 인력신고 양식(.xls, .xlsx) · 맨 위 제목행은 자동으로 뺍니다</span>
        </form>
        <div id="lxPreview"></div>
      </div>

      <div class="lx-card">
        <div class="lx-card-h">② 등록된 인력 현황
          <span class="lx-count" id="lxCount"></span>
        </div>
        <table id="lxTable" class="display nowrap stripe hover cell-border order-column" style="width:100%"></table>
      </div>

    </div>
  </div>
</div>

<script type="text/javascript" src="/asset/js/ui-message.js"></script>
<script type="text/javascript">
(function(){
  var API = { list:'/user/licnumList.do', preview:'/user/previewExcel.do', save:'/user/CellsaveExcelData.do' };
  var lxDt = null;                    /* DataTable — 한 번만 만들고 자료만 갈아 끼운다 */
  var previewData = [];               /* 미리보기로 읽은 행 */
  var previewHosp = '';               /* 미리보기 때의 병원 — 저장할 때 바뀌었으면 막는다 */
  var lastHosp = null;

  function el(id){ return document.getElementById(id); }
  function esc(s){ return String(s==null?'':s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;'); }
  function strip(d){ return (d==null) ? '' : String(d).replace(/<[^>]*>/g, ''); }
  function getCookie(nm){
    var m = ('; '+document.cookie).split('; '+nm+'=');
    return (m.length===2) ? decodeURIComponent(m.pop().split(';').shift()) : '';
  }
  function hospCd(){ return String(getCookie('s_hospid')||'').trim(); }
  /* 병원명 쿠키 s_hospnm 은 login 화면이 escape() 로 심는다(%uC778…) — decodeURIComponent 는 여기서 던지므로 unescape 로 읽는다 */
  function hospNmCookie(){
    var m = ('; '+document.cookie).split('; s_hospnm=');
    var v = (m.length===2) ? m.pop().split(';').shift() : '';
    return String(unescape(v)||'').trim();
  }
  /* 날짜 표기 : 20260107 → 2026-01-07 (형식이 다르면 원문 그대로) */
  function ymd(v){ var s=String(v||''); return /^\d{8}$/.test(s) ? s.substring(0,4)+'-'+s.substring(4,6)+'-'+s.substring(6,8) : s; }
  /* 주민번호 : 앞 6자리만 — 나머지는 가린다 (화면·복사·엑셀·출력 모두) */
  function jumin(v){ var s=String(v||'').replace(/[^0-9]/g,''); return s.length>=6 ? s.substring(0,6)+'-*******' : ''; }
  function alertBox(msg, icon){
    if (window._alertBox) window._alertBox(msg, { icon: icon || 'ℹ️' });
    else alert(String(msg).replace(/<[^>]*>/g, ''));
  }
  function confirmBox(opts){
    if (window._confirmBox) window._confirmBox(opts);
    else if (confirm(String(opts.msg).replace(/<[^>]*>/g, ''))) opts.onOk();
  }
  function post(url, params){
    var body = new URLSearchParams();
    for (var k in params) if (params[k]!=null) body.append(k, params[k]);
    return fetch(url, { method:'POST', credentials:'same-origin', body: body })
      .then(function(r){ return r.json(); });
  }

  /* ── 현황 그리드 열 정의 (머리 th 도 여기서 만든다 → 열 수가 어긋나지 않는다) ── */
  var COLS = [
    { title:'면허종별',       data:'licenseGb' },
    { title:'구분·세부종별',   data:'doctorGb' },
    { title:'형태·직책',       data:'doctorType' },
    { title:'성명',           data:'name', cls:'name' },
    { title:'주민번호',       data:'jumin', mask:true },
    { title:'면허번호',       data:'licNum' },
    { title:'입사일자',       data:'ipDt', date:true },
    { title:'근무형태',       data:'workGb' },
    { title:'구분',           data:'vacGb' },
    { title:'병동명',         data:'wardNm' },
    { title:'근무시작일자',   data:'wardStrdt', date:true },
    { title:'근무종료일자',   data:'wardEnddt', date:true },
    { title:'최종변경',       data:'updDttm', stamp:true },
    { title:'변경자',         data:'updUser' }
  ];
  function colDef(c){
    return {
      title: c.title, data: c.data, className: (c.cls||'') + ' dt-center',
      render: function(d, t){
        var v = d;
        if (c.mask) v = jumin(d);
        else if (c.date) v = ymd(d);
        else if (c.stamp) v = String(d||'').replace('T',' ').substring(0,19);
        if (t !== 'display') return (c.mask||c.date||c.stamp) ? v : (d||'');
        return esc(v);
      }
    };
  }

  function grid(){
    if (lxDt) return lxDt;
    /* 머리 th 를 COLS 로 만든다 */
    var tr = '';
    for (var i=0;i<COLS.length;i++) tr += '<th>'+esc(COLS[i].title)+'</th>';
    el('lxTable').innerHTML = '<thead><tr>'+tr+'</tr></thead>';
    lxDt = $('#lxTable').DataTable({
      language: {
        search: "&nbsp;자 료 검 색 : ",
        emptyTable: "등록된 인력 자료가 없습니다. 위에서 엑셀을 올려 저장하세요.",
        zeroRecords: "일치하는 인력이 없습니다.",
        info: "현재 _START_ - _END_ / 총 _TOTAL_명",
        infoEmpty: "0명",
        infoFiltered: "( _MAX_명 중 필터 )",
        paginate: { next:"다음", previous:"이전" }
      },
      data: [],
      columns: COLS.map(colDef),
      order: [],
      autoWidth: false,
      lengthChange: false,
      pageLength: 100,
      scrollX: true,
      scrollY: 'max(240px, calc(100vh - 470px))',
      scrollCollapse: false,
      rowCallback: function(row){ $(row).find('td').css('padding','3px'); },
      dom: '<"row"<"col-sm-7"B><"col-sm-5"f>>t<"row mt-2"<"col-sm-6"i><"col-sm-6"p>>',
      buttons: [
        { extend:'copy',       text:'복사.', exportOptions:{ format:{ body:strip } } },
        { extend:'excelHtml5', text:'엑셀.', title:'인력신고현황', exportOptions:{ format:{ body:strip } } },
        { extend:'print',      text:'출력.', title:'인력신고현황', autoPrint:true, exportOptions:{ format:{ body:strip } } }
      ]
    });
    return lxDt;
  }

  /* ── 현황 읽기 — 쿠키 병원 것만 ── */
  function lxLoad(){
    var h = hospCd();
    var g = grid();
    el('lxHospCd').textContent = h || '-';
    el('lxHospCd').classList.toggle('empty', !h);
    el('lxHospNm').textContent = h ? hospNmCookie() : '-';
    el('lxWarn').style.display = h ? 'none' : '';
    if (!h){ g.clear().draw(); el('lxCount').textContent = ''; return; }
    post(API.list, { hospCd: h }).then(function(j){
      var rows = (j && j.data) || [];
      if (rows.length && rows[0].hospNm) el('lxHospNm').textContent = rows[0].hospNm;
      g.clear();
      if (rows.length) g.rows.add(rows);
      g.columns.adjust().draw();
      el('lxCount').textContent = rows.length + '명';
    }).catch(function(){
      alertBox('인력 현황을 불러오지 못했습니다. 다시 시도해 주세요.', '⚠️');
    });
  }

  /* ── 미리보기 ── */
  function resetPreview(){
    previewData = []; previewHosp = '';
    el('lxPreview').innerHTML = '';
    el('lxSave').style.display = 'none';
  }
  el('lxFile').addEventListener('change', resetPreview);

  el('lxForm').addEventListener('submit', function(e){
    e.preventDefault();
    var h = hospCd();
    if (!h){ alertBox('상단 [병원검색]에서 요양기관을 먼저 고르세요.', '⚠️'); return; }
    var f = el('lxFile');
    if (!f.files || f.files.length === 0){ alertBox('파일을 선택해 주세요.', '⚠️'); return; }

    var box = el('lxPreview');
    box.innerHTML = '<div class="loading-overlay"><div class="spinner"></div>엑셀 파일을 분석 중입니다...</div>';
    el('lxSave').style.display = 'none';

    var fd = new FormData(); fd.append('excelFile', f.files[0]);
    fetch(API.preview, { method:'POST', credentials:'same-origin', body: fd })
      .then(function(res){
        var ct = res.headers.get('content-type') || '';
        if (ct.indexOf('application/json') < 0){
          throw new Error('서버에서 JSON 응답을 받지 못했습니다. (HTTP ' + res.status + ')');
        }
        return res.json();
      })
      .then(function(result){
        if (result.error) throw new Error(result.error);
        box.innerHTML = '';
        var data = result.data || [];
        renderValidation(result);
        if (data.length) renderTable(data, result.headerValidation || []);
        previewData = data;
        previewHosp = h;
        el('lxSave').style.display = (result.formatValid !== false && data.length) ? '' : 'none';
        if (!data.length) alertBox('읽을 인력 행이 없습니다. 양식을 확인해 주세요.', '⚠️');
      })
      .catch(function(err){
        box.innerHTML = '';
        alertBox('미리보기 실패: ' + esc(err.message), '⚠️');
      });
  });

  /* 서식 검증 결과 */
  function renderValidation(r){
    var box = el('lxPreview');
    var missing = r.missingHeaders || [], unknown = r.unknownHeaders || [];
    var ok = (r.formatValid !== false) && missing.length === 0;
    var head = document.createElement('div');
    head.className = 'valid-box ' + (ok ? 'success' : 'warning');
    if (r.titleRowDetected){
      var t = document.createElement('div');
      t.style.cssText = 'color:#6b7280; margin-bottom:6px; font-size:12px;';
      t.innerHTML = '<i class="fas fa-info-circle"></i> 상단 제목행을 자동으로 뺐습니다. <span style="color:#9ca3af;">(' + esc(r.titleRowText||'') + ')</span>';
      head.appendChild(t);
    }
    var s = document.createElement('div');
    s.className = 'valid-summary ' + (ok ? 'pass' : 'fail');
    var type = r.matchedType ? ' <span style="background:#e0e7ff; color:#4338ca; padding:2px 10px; border-radius:12px; font-size:12px; font-weight:600;">' + esc(r.matchedType) + ' 양식</span>' : '';
    s.innerHTML = (ok ? '✔ 서식 검증 통과' : '⚠ 서식 확인 필요') + type +
      ' <span style="font-weight:400; font-size:13px; color:#6b7280;">(' + (r.matchCount||0) + '/' + (r.totalColumns||0) + '개 컬럼 일치 · ' + ((r.data||[]).length) + '명)</span>';
    head.appendChild(s);
    var badges = document.createElement('div');
    (r.headerValidation || []).forEach(function(h){
      var b = document.createElement('span');
      b.className = 'badge-col ' + (h.valid ? 'match' : 'mismatch');
      b.textContent = h.valid ? h.name : h.name + ' ✗';
      badges.appendChild(b);
    });
    head.appendChild(badges);
    if (missing.length){
      var m = document.createElement('div'); m.className = 'missing-info';
      m.innerHTML = '<b>누락 컬럼:</b> ' + esc(missing.join(', '));
      head.appendChild(m);
    }
    if (unknown.length){
      var u = document.createElement('div'); u.className = 'missing-info';
      u.innerHTML = '<b>인식 불가 컬럼:</b> ' + esc(unknown.join(', '));
      head.appendChild(u);
    }
    box.appendChild(head);
  }

  /* 미리보기 표 (읽은 그대로 — 저장 전 확인용) */
  function renderTable(data, validation){
    var box = el('lxPreview');
    var validMap = {};
    validation.forEach(function(h){ validMap[h.name] = h.valid; });

    var bar = document.createElement('div');
    bar.className = 'data-count-bar';
    bar.innerHTML = '<span>총 <span class="count">' + data.length + '</span>명을 읽었습니다 · 저장하기 전에 확인하세요</span>';
    var x = document.createElement('button');
    x.type = 'button'; x.className = 'close-preview-btn'; x.title = '미리보기 닫기'; x.textContent = '×';
    x.addEventListener('click', resetPreview);
    bar.appendChild(x);
    box.appendChild(bar);

    var wrap = document.createElement('div'); wrap.className = 'table-scroll-wrapper';
    var table = document.createElement('table');
    var thead = document.createElement('thead'), hr = document.createElement('tr');
    var keys = Object.keys(data[0]);
    keys.forEach(function(k){
      var th = document.createElement('th');
      th.textContent = k;
      th.className = validMap[k] === true ? 'col-valid' : (validMap[k] === false ? 'col-invalid' : 'col-default');
      hr.appendChild(th);
    });
    thead.appendChild(hr); table.appendChild(thead);
    var tb = document.createElement('tbody');
    data.forEach(function(row){
      var tr = document.createElement('tr');
      keys.forEach(function(k){
        var td = document.createElement('td');
        /* 주민번호 칸은 미리보기에서도 앞 6자리만 보인다 */
        var v = row[k] == null ? '' : row[k];
        if (k === '주민등록번호') v = jumin(v);
        td.textContent = v;
        if (validMap[k] === false) td.className = 'cell-warn';
        tr.appendChild(td);
      });
      tb.appendChild(tr);
    });
    table.appendChild(tb); wrap.appendChild(table); box.appendChild(wrap);
  }

  /* ── 저장 ── */
  el('lxSave').addEventListener('click', function(){
    var h = hospCd();
    if (!h){ alertBox('상단 [병원검색]에서 요양기관을 먼저 고르세요.', '⚠️'); return; }
    if (!previewData.length){ alertBox('저장할 데이터가 없습니다.', '⚠️'); return; }
    if (h !== previewHosp){
      alertBox('미리보기 뒤에 병원이 바뀌었습니다.<br>다시 미리보기를 눌러 확인한 뒤 저장하세요.', '⚠️');
      resetPreview();
      return;
    }
    confirmBox({
      msg: '인력 <b>' + previewData.length + '명</b>을 이 요양기관의 인력신고에 저장합니다.<br>계속할까요?',
      icon: '💾', okText: '저장', okColor: 'blue',
      onOk: doSave
    });
  });

  function doSave(){
    var h = previewHosp;
    fetch(API.save, {
      method:'POST', credentials:'same-origin',
      headers:{ 'Content-Type':'application/json' },
      body: JSON.stringify({ hospCd: h, data: previewData })
    })
      .then(function(res){ return res.json(); })
      .then(function(result){
        if (result.success){
          resetPreview();
          el('lxFile').value = '';
          alertBox('정상적으로 저장되었습니다.<br>아래 현황을 새로 읽었습니다.', '✅');
          lxLoad();
        } else {
          alertBox('저장 실패: ' + esc(result.message || ''), '⚠️');
        }
      })
      .catch(function(){ alertBox('서버 오류가 발생했습니다. 다시 시도해 주세요.', '⚠️'); });
  }

  /* ── 시작 ── */
  if (getCookie('s_wnn_yn') === 'Y') el('lxRole').style.display = '';
  lastHosp = hospCd();
  lxLoad();
  /* 상단 [병원검색]으로 병원이 바뀌면 — 미리보기를 비우고 현황을 그 병원 것으로 다시 읽는다 */
  setInterval(function(){
    var c = hospCd();
    if (c !== lastHosp){
      lastHosp = c;
      resetPreview();
      lxLoad();
    }
  }, 1000);
})();
</script>
