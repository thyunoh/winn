<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%--
  위너넷 관리자 대시보드 (2026-12-08)
    · 위너넷 병원(WINNER_YN='Y')으로 /user/dashboard.do 에 들어오면 이 화면이 열린다 (UserController.main1).
    · 자료 : /dash/wnnDashData.do?ym=YYYYMM (DashController · Dash_SQL.xml)
    · 기준월 = 자료(청구서·환자평가표)의 진료년월. 기본은 전월.
--%>
<style>
  #wnnDash{ --wd-blue:#1a8fd8; --wd-line:#e4e9f0; --wd-txt:#2b3a55; --wd-sub:#7a879c;
            --wd-red:#e5484d; --wd-orange:#f59e0b; --wd-green:#16a34a; --wd-purple:#7c5cd6;
            color:var(--wd-txt); font-size:13px; padding:14px 18px 24px; }
  #wnnDash .wd-top{display:flex;align-items:center;gap:8px;margin-bottom:12px}
  #wnnDash .wd-top h2{margin:0 14px 0 0;font-size:18px;font-weight:700}
  #wnnDash .wd-top select{height:30px;border:1px solid #cfd7e3;border-radius:4px;padding:0 6px;font-size:13px}
  #wnnDash .wd-top .wd-sp{flex:1}
  #wnnDash .wd-top .wd-upd{color:var(--wd-sub);font-size:12px}
  #wnnDash .wd-top .wd-btn{height:30px;border:1px solid #cfd7e3;background:#fff;border-radius:4px;padding:0 10px;cursor:pointer}

  #wnnDash .wd-kpis{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px;margin-bottom:12px}
  #wnnDash .wd-kpi{background:#fff;border-radius:6px;box-shadow:0 1px 3px rgba(0,0,0,.06);overflow:hidden;cursor:pointer;transition:transform .15s}
  #wnnDash .wd-kpi:hover{transform:translateY(-2px)}
  #wnnDash .wd-kpi .hd{background:var(--wd-blue);color:#fff;font-weight:700;font-size:14px;text-align:center;padding:7px 0}
  #wnnDash .wd-kpi.warn .hd{background:var(--wd-orange)} #wnnDash .wd-kpi.alert .hd{background:var(--wd-red)} #wnnDash .wd-kpi.ok .hd{background:var(--wd-green)}
  #wnnDash .wd-kpi .bd{padding:10px 14px}
  #wnnDash .wd-kpi .big{font-size:28px;font-weight:800;text-align:right;line-height:1.15}
  #wnnDash .wd-kpi .big small{font-size:14px;font-weight:600;color:var(--wd-sub);margin-left:3px}
  #wnnDash .wd-kpi .meta{display:flex;justify-content:space-between;color:var(--wd-sub);font-size:12px;margin-top:5px}
  #wnnDash .up{color:var(--wd-green);font-weight:700} #wnnDash .dn{color:var(--wd-red);font-weight:700}
  #wnnDash .wd-bar{height:6px;background:#e8eef6;border-radius:3px;margin-top:7px;overflow:hidden}
  #wnnDash .wd-bar span{display:block;height:100%;background:var(--wd-blue)}

  #wnnDash .wd-row{display:grid;gap:12px;margin-bottom:12px}
  #wnnDash .r1{grid-template-columns:2fr 1fr}
  #wnnDash .r2{grid-template-columns:repeat(3,minmax(0,1fr))}
  #wnnDash .wd-panel{background:#fff;border-radius:6px;box-shadow:0 1px 3px rgba(0,0,0,.06);display:flex;flex-direction:column;min-width:0}
  #wnnDash .wd-panel .ph{display:flex;align-items:center;padding:10px 14px;border-bottom:1px solid var(--wd-line)}
  #wnnDash .wd-panel .ph b{font-size:14px}
  #wnnDash .wd-panel .ph .cnt{margin-left:8px;background:#eef4fb;color:#1476b6;border-radius:10px;padding:1px 8px;font-size:11px;font-weight:700}
  #wnnDash .wd-panel .ph .cnt.red{background:#fde8e8;color:var(--wd-red)}
  #wnnDash .wd-panel .ph a.more{margin-left:auto;color:var(--wd-sub);font-size:12px;text-decoration:none}
  #wnnDash .wd-panel .ph a.more:hover{color:var(--wd-blue)}
  #wnnDash .wd-panel .pb{padding:8px 14px 10px;flex:1;min-height:0}
  #wnnDash .wd-panel .pb.scroll{overflow:auto;height:calc((100vh - 560px) / 2 + 160px);min-height:220px}
  #wnnDash .wd-chart{position:relative;height:250px}
  #wnnDash table{width:100%;border-collapse:collapse;table-layout:fixed}
  #wnnDash th{position:sticky;top:0;background:#fff;font-size:12px;color:var(--wd-sub);font-weight:600;text-align:left;padding:5px 6px;border-bottom:1px solid var(--wd-line)}
  #wnnDash td{padding:6px 6px;border-bottom:1px solid #f1f4f8;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
  #wnnDash td.r,#wnnDash th.r{text-align:right} #wnnDash td.c,#wnnDash th.c{text-align:center}
  #wnnDash tr:hover td{background:#f7faff}
  #wnnDash .tag{display:inline-block;border-radius:3px;padding:1px 6px;font-size:11px;font-weight:700}
  #wnnDash .t-red{background:#fde8e8;color:var(--wd-red)} #wnnDash .t-or{background:#fff3dc;color:#b86e00}
  #wnnDash .t-gr{background:#e3f6ea;color:var(--wd-green)} #wnnDash .t-bl{background:#e6f1fb;color:#1476b6} #wnnDash .t-gy{background:#eef0f3;color:#667}
  #wnnDash .wd-empty{color:var(--wd-sub);text-align:center;padding:24px 0}
  /* 자주 본 실무 Q&A */
  #wnnDash .r3{grid-template-columns:2fr 1fr}
  #wnnDash .wd-panel .ph select{margin-left:10px;height:24px;border:1px solid #cfd7e3;border-radius:4px;font-size:12px;padding:0 4px}
  #wnnDash .wd-panel .ph .sum{margin-left:10px;color:var(--wd-sub);font-size:12px}
  #wnnDash .qrk{display:inline-block;width:20px;height:20px;line-height:20px;border-radius:50%;background:#eef0f3;color:#667;font-size:11px;font-weight:700;text-align:center}
  #wnnDash .qrk.top3{background:var(--wd-blue);color:#fff}
  #wnnDash tr.qrow{cursor:pointer}
  #wnnDash .qbar{display:flex;align-items:center;gap:6px}
  #wnnDash .qbar i{display:block;height:8px;border-radius:4px;background:#8cc4ec;flex:none}
  #wnnDash .qbar b{font-size:12px}
  #wnnDash .wd-msg{background:#fde8e8;color:var(--wd-red);border-radius:4px;padding:8px 12px;margin-bottom:10px;display:none}
</style>

<div class="dashboard-wrapper">
 <div class="dashboard-ecommerce">
  <div class="container-fluid dashboard-content">
   <div id="wnnDash">

    <div class="wd-top">
      <h2>위너넷 운영 현황</h2>
      <span>기준 진료년월</span>
      <select id="wdYear"></select><span>년</span>
      <select id="wdMonth"></select><span>월</span>
      <button type="button" class="wd-btn" onclick="wdLoad()"><i class="fas fa-sync-alt"></i> 새로고침</button>
      <div class="wd-sp"></div>
      <span class="wd-upd" id="wdNow"></span>
    </div>
    <div class="wd-msg" id="wdMsg"></div>

    <!-- 요약 카드 -->
    <div class="wd-kpis">
      <div class="wd-kpi" onclick="wdGo('/user/hospcd.do')">
        <div class="hd">계약 병원</div>
        <div class="bd">
          <div class="big"><span id="kContCnt">-</span><small>곳</small></div>
          <div class="meta"><span>이번달 신규 승인</span><span class="up" id="kNewCnt">-</span></div>
          <div class="meta"><span>이번달 중지</span><span class="dn" id="kStopCnt">-</span></div>
        </div>
      </div>
      <div class="wd-kpi" onclick="wdGo('/main/uploadStat.do')">
        <div class="hd">기준월 자료 업로드</div>
        <div class="bd">
          <div class="big"><span id="kUpCnt">-</span><small id="kUpTot">/ -</small></div>
          <div class="wd-bar"><span id="kUpBar" style="width:0%"></span></div>
          <div class="meta"><span>완료율 <b id="kUpRate">-</b></span><span id="kUpYm"></span></div>
        </div>
      </div>
      <div class="wd-kpi warn" onclick="wdGo('/join/joinReq.do')">
        <div class="hd">신규 가입 신청</div>
        <div class="bd">
          <div class="big"><span id="kJoinCnt">-</span><small>건</small></div>
          <div class="meta"><span>승인 대기</span><span id="kJoinCnt2">-</span></div>
          <div class="meta"><span>이번달 승인</span><span id="kJoinCfm">-</span></div>
        </div>
      </div>
      <div class="wd-kpi warn" onclick="wdGo('/user/hospcd.do')">
        <div class="hd">계약 만료 예정</div>
        <div class="bd">
          <div class="big"><span id="kExp60">-</span><small>곳</small></div>
          <div class="meta"><span>30일 이내</span><span class="dn" id="kExp30">-</span></div>
          <div class="meta"><span>60일 이내</span><span id="kExp60b">-</span></div>
        </div>
      </div>
    </div>

    <!-- 차트 -->
    <div class="wd-row r1">
      <div class="wd-panel">
        <div class="ph"><b>월별 계약 병원 · 자료 업로드 병원</b><a class="more" href="javascript:wdGo('/main/uploadStat.do')">샘파일 업로드 현황 ›</a></div>
        <div class="pb"><div class="wd-chart"><canvas id="wdTrend"></canvas></div></div>
      </div>
      <div class="wd-panel">
        <div class="ph"><b>계약 구분별 병원</b></div>
        <div class="pb"><div class="wd-chart"><canvas id="wdType"></canvas></div></div>
      </div>
    </div>

    <!-- 처리할 일 -->
    <div class="wd-row r2">
      <div class="wd-panel">
        <div class="ph"><b>기준월 자료 미업로드 병원</b><span class="cnt red" id="cNoUp">0</span><a class="more" href="javascript:wdGo('/main/magamFileUpload.do')">청구.평가 업로드 ›</a></div>
        <div class="pb scroll">
          <table><colgroup><col><col style="width:90px"><col style="width:96px"></colgroup>
            <thead><tr><th>병원명</th><th class="c">최종 진료월</th><th class="c">상태</th></tr></thead>
            <tbody id="tNoUp"></tbody></table>
        </div>
      </div>
      <div class="wd-panel">
        <div class="ph"><b>최근 자료 올리기</b><span class="cnt" id="cRecent">0</span><span style="margin-left:8px;color:#7a879c;font-size:12px">최근 30일</span><a class="more" href="javascript:wdGo('/main/uploadStat.do')">샘파일 업로드 현황 ›</a></div>
        <div class="pb scroll">
          <table><colgroup><col style="width:96px"><col><col style="width:70px"><col style="width:84px"></colgroup>
            <thead><tr><th>작업일시</th><th>병원명</th><th class="c">진료월</th><th class="c">구분</th></tr></thead>
            <tbody id="tRecent"></tbody></table>
        </div>
      </div>
      <div class="wd-panel">
        <div class="ph"><b>가입 신청 · 계약 만료 예정</b><span class="cnt" id="cCj">0</span><a class="more" href="javascript:wdGo('/user/hospcd.do')">계약관리 ›</a></div>
        <div class="pb scroll">
          <table><colgroup><col style="width:70px"><col><col style="width:86px"><col style="width:64px"></colgroup>
            <thead><tr><th>구분</th><th>병원명</th><th class="c">일자</th><th class="r">D-day</th></tr></thead>
            <tbody id="tCj"></tbody></table>
        </div>
      </div>
    </div>

    <!-- 자주 본 WinCheck 실무 Q&A (병원이 실제로 본 기록 기준, 위너넷·테스트 병원 제외) -->
    <div class="wd-row r3">
      <div class="wd-panel">
        <div class="ph"><b>자주 본 실무 Q&amp;A TOP 10</b>
          <select id="wdQnaDays" onchange="wdQnaLoad()">
            <option value="0">전체 기간</option><option value="90">최근 90일</option><option value="30">최근 30일</option>
          </select>
          <span class="sum" id="wdQnaSum"></span>
          <a class="more" href="javascript:wdGo('/mangr/qnacd.do')">실무 Q&amp;A ›</a></div>
        <div class="pb">
          <table><colgroup><col style="width:40px"><col style="width:150px"><col><col style="width:150px"><col style="width:60px"><col style="width:90px"></colgroup>
            <thead><tr><th class="c">순위</th><th>분류</th><th>질문</th><th>조회</th><th class="r">병원</th><th class="c">최근 조회</th></tr></thead>
            <tbody id="tQna"></tbody></table>
        </div>
      </div>
      <div class="wd-panel">
        <div class="ph"><b>분류별 조회</b></div>
        <div class="pb"><div class="wd-chart" style="height:330px"><canvas id="wdQnaCat"></canvas></div></div>
      </div>
    </div>

   </div>
  </div>
 </div>
</div>

<script type="text/javascript">
(function(){
  // 기준월 선택 (기본 전월)
  var d = new Date(); d.setMonth(d.getMonth() - 1);
  var y = d.getFullYear(), m = d.getMonth() + 1;
  var ys = document.getElementById('wdYear'), ms = document.getElementById('wdMonth');
  for (var i = y + 1; i >= y - 4; i--) ys.add(new Option(i, i, i === y, i === y));
  for (var j = 1; j <= 12; j++) { var v = (j < 10 ? '0' : '') + j; ms.add(new Option(v, v, j === m, j === m)); }
  ys.onchange = ms.onchange = function(){ wdLoad(); };
})();

var wdTrendChart = null, wdTypeChart = null;

function wdGo(url){ location.href = url; }
function wdEsc(s){ return String(s == null ? '' : s).replace(/[&<>"']/g, function(c){ return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]; }); }
function wdNum(v){ v = Number(v || 0); return v.toLocaleString(); }
function wdYm(s){ s = String(s || ''); return s.length === 6 ? s.substring(0,4) + '-' + s.substring(4) : (s || '-'); }
function wdSet(id, v){ var el = document.getElementById(id); if (el) el.textContent = v; }
function wdAgo(min){
  min = Number(min || 0);
  if (min < 60) return min + '분';
  if (min < 60 * 48) return Math.floor(min / 60) + '시간';
  return Math.floor(min / 1440) + '일';
}
function wdEmpty(tb, cols, msg){ document.getElementById(tb).innerHTML = '<tr><td colspan="' + cols + '" class="wd-empty">' + msg + '</td></tr>'; }

function wdLoad(){
  var ym = document.getElementById('wdYear').value + document.getElementById('wdMonth').value;
  $('#wdMsg').hide();
  $.ajax({
    url: '/dash/wnnDashData.do', type: 'post', data: { ym: ym }, dataType: 'json',
    success: function(r){
      if (!r || !r.ok) { $('#wdMsg').text((r && r.msg) || '자료를 불러오지 못했습니다.').show(); return; }
      wdRender(r);
    },
    error: function(){ $('#wdMsg').text('자료를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.').show(); }
  });
}

function wdRender(r){
  var k = r.kpi || {};
  wdSet('wdNow', '조회 ' + (r.now || ''));
  // 요약 카드
  var cont = Number(k.contCnt || 0), up = Number(k.upCnt || 0);
  var rate = cont ? Math.round(up * 100 / cont) : 0;
  wdSet('kContCnt', wdNum(cont));
  wdSet('kNewCnt', '+' + wdNum(k.newCnt));
  wdSet('kStopCnt', '-' + wdNum(k.stopCnt));
  wdSet('kUpCnt', wdNum(up));
  wdSet('kUpTot', '/ ' + wdNum(cont));
  wdSet('kUpRate', rate + '%');
  wdSet('kUpYm', wdYm(r.ym) + ' 진료분');
  document.getElementById('kUpBar').style.width = Math.min(rate, 100) + '%';
  wdSet('kJoinCnt', wdNum(k.joinCnt));
  wdSet('kJoinCnt2', wdNum(k.joinCnt) + '건');
  wdSet('kJoinCfm', wdNum(k.joinCfmCnt) + '건');
  wdSet('kExp60', wdNum(k.exp60Cnt));
  wdSet('kExp30', wdNum(k.exp30Cnt) + '곳');
  wdSet('kExp60b', wdNum(k.exp60Cnt) + '곳');

  // 월별 추이
  var tr = r.trend || [];
  if (wdTrendChart) wdTrendChart.destroy();
  wdTrendChart = new Chart(document.getElementById('wdTrend'), {
    data: {
      labels: tr.map(function(x){ return String(x.ym).substring(2,4) + '.' + String(x.ym).substring(4); }),
      datasets: [
        { type:'bar',  label:'자료 올린 병원', data: tr.map(function(x){ return Number(x.upCnt || 0); }),
          backgroundColor:'#1a8fd8', borderRadius:3, maxBarThickness:26, order:2 },
        { type:'line', label:'계약 병원', data: tr.map(function(x){ return Number(x.contCnt || 0); }),
          borderColor:'#7c5cd6', backgroundColor:'#7c5cd6', tension:.3, pointRadius:3, order:1 }
      ]
    },
    options: { maintainAspectRatio:false,
      plugins:{ legend:{ position:'top', align:'end', labels:{ boxWidth:12 } },
                tooltip:{ callbacks:{ label:function(c){ return c.dataset.label + ': ' + c.parsed.y + '곳'; } } } },
      scales:{ y:{ beginAtZero:true, ticks:{ precision:0 }, grid:{ color:'#eef1f5' } }, x:{ grid:{ display:false } } } }
  });

  // 계약 구분별
  var ct = r.contType || [];
  if (wdTypeChart) wdTypeChart.destroy();
  wdTypeChart = new Chart(document.getElementById('wdType'), {
    type:'doughnut',
    data:{ labels: ct.map(function(x){ return x.conactNm; }),
           datasets:[{ data: ct.map(function(x){ return Number(x.cnt || 0); }),
                       backgroundColor:['#1a8fd8','#7c5cd6','#16a34a','#f59e0b','#e5484d','#9aa5b5'], borderWidth:2, borderColor:'#fff' }] },
    options:{ maintainAspectRatio:false, cutout:'60%',
      plugins:{ legend:{ position:'right', labels:{ boxWidth:12 } },
                tooltip:{ callbacks:{ label:function(c){ return c.label + ': ' + c.parsed + '곳'; } } } } }
  });

  // 미업로드 병원
  var nu = r.noUpload || [], ymNum = Number(r.ym), h = '';
  wdSet('cNoUp', nu.length >= 100 ? '100+' : nu.length);
  nu.forEach(function(x){
    var last = x.lastYm ? Number(x.lastYm) : 0, tag;
    if (!last) tag = '<span class="tag t-gy">자료 없음</span>';
    else {
      var gap = (Math.floor(ymNum / 100) * 12 + ymNum % 100) - (Math.floor(last / 100) * 12 + last % 100);
      tag = gap >= 2 ? '<span class="tag t-red">' + gap + '개월 누락</span>' : '<span class="tag t-or">기준월 대기</span>';
    }
    h += '<tr title="' + wdEsc(x.hospCd) + (x.lastDt ? ' · 최종 작업 ' + wdEsc(x.lastDt) : '') + '"><td>' + wdEsc(x.hospNm) + '</td><td class="c">' + wdYm(x.lastYm) + '</td><td class="c">' + tag + '</td></tr>';
  });
  if (h) document.getElementById('tNoUp').innerHTML = h; else wdEmpty('tNoUp', 3, '기준월 자료를 모두 올렸습니다.');


  // 가입신청 · 만료예정
  var cj = r.contJoin || []; h = '';
  wdSet('cCj', cj.length);
  cj.forEach(function(x){
    if (x.gb === 'J') {
      h += '<tr><td><span class="tag t-or">가입신청</span></td><td>' + wdEsc(x.hospNm) + '</td><td class="c">' + wdEsc(x.dt) + '</td><td class="r">승인대기</td></tr>';
    } else {
      var dd = Number(x.dday || 0);
      h += '<tr><td><span class="tag ' + (dd <= 30 ? 't-red' : 't-gy') + '">만료</span></td><td>' + wdEsc(x.hospNm) + '</td><td class="c">' + wdEsc(x.dt) + '</td><td class="r' + (dd <= 30 ? ' dn' : '') + '">D-' + dd + '</td></tr>';
    }
  });
  if (h) document.getElementById('tCj').innerHTML = h; else wdEmpty('tCj', 4, '대기 중인 가입신청·만료 예정 계약이 없습니다.');

  // 최근 자료 올리기
  var rc = r.recent || []; h = '';
  wdSet('cRecent', rc.length);
  rc.forEach(function(x){
    h += '<tr title="' + wdEsc(x.lastDt) + '"><td>' + wdEsc(String(x.lastDt || '').substring(5)) + '</td><td>' + wdEsc(x.hospNm) + '</td><td class="c">' + wdYm(x.ym) + '</td><td class="c"><span class="tag ' + (x.gubun === '청구서' ? 't-bl' : 't-gr') + '">' + wdEsc(x.gubun) + '</span></td></tr>';
  });
  if (h) document.getElementById('tRecent').innerHTML = h; else wdEmpty('tRecent', 4, '최근 30일 동안 올린 자료가 없습니다.');
}

// 자주 본 실무 Q&A
var wdQnaCatChart = null;
function wdQnaLoad(){
  $.ajax({
    url: '/dash/wnnQnaTop.do', type: 'post', data: { days: document.getElementById('wdQnaDays').value }, dataType: 'json',
    success: function(r){
      if (!r || !r.ok) { wdEmpty('tQna', 6, wdEsc((r && r.msg) || 'Q&A 자료를 불러오지 못했습니다.')); return; }
      wdQnaRender(r);
    },
    error: function(){ wdEmpty('tQna', 6, 'Q&A 자료를 불러오지 못했습니다.'); }
  });
}
function wdQnaRender(r){
  var s = r.sum || {}, tp = r.top || [], h = '';
  wdSet('wdQnaSum', '조회 ' + wdNum(s.viewCnt) + '회 · ' + wdNum(s.hospCnt) + '개 병원 · ' + wdNum(s.kbCnt) + '개 질문');
  var max = tp.length ? Number(tp[0].viewCnt || 1) : 1;
  tp.forEach(function(x, i){
    var w = Math.max(4, Math.round(Number(x.viewCnt || 0) * 90 / max));
    h += '<tr class="qrow" onclick="wdQnaOpen(' + Number(x.kbId) + ')" title="' + wdEsc(x.title) + ' — 눌러서 답변 보기">'
       + '<td class="c"><span class="qrk' + (i < 3 ? ' top3' : '') + '">' + (i + 1) + '</span></td>'
       + '<td>' + wdEsc(x.catNm) + '</td>'
       + '<td>' + (x.topYn === 'Y' ? '<span class="tag t-bl" title="자주하는 질문으로 지정됨">자주</span> ' : '') + wdEsc(x.title) + '</td>'
       + '<td><div class="qbar"><i style="width:' + w + 'px"></i><b>' + wdNum(x.viewCnt) + '회</b></div></td>'
       + '<td class="r">' + wdNum(x.hospCnt) + '곳</td>'
       + '<td class="c">' + wdEsc(x.lastDt) + '</td></tr>';
  });
  if (h) document.getElementById('tQna').innerHTML = h; else wdEmpty('tQna', 6, '이 기간에 병원이 본 Q&A 가 없습니다.');

  var ct = r.cat || [];
  if (wdQnaCatChart) wdQnaCatChart.destroy();
  wdQnaCatChart = new Chart(document.getElementById('wdQnaCat'), {
    type:'bar',
    data:{ labels: ct.map(function(x){ return x.catNm; }),
           datasets:[{ data: ct.map(function(x){ return Number(x.viewCnt || 0); }), backgroundColor:'#1a8fd8', borderRadius:3, maxBarThickness:22 }] },
    options:{ indexAxis:'y', maintainAspectRatio:false,
      plugins:{ legend:{ display:false }, tooltip:{ callbacks:{ label:function(c){ return '조회 ' + c.parsed.x + '회'; } } } },
      scales:{ x:{ beginAtZero:true, ticks:{ precision:0 }, grid:{ color:'#eef1f5' } }, y:{ grid:{ display:false } } } }
  });
}
// 질문을 누르면 실무 Q&A 화면에서 그 답변을 바로 연다 (qnacd.jsp 가 sessionStorage 'wqaOpenKb' 를 읽는다)
function wdQnaOpen(kbId){
  try { sessionStorage.setItem('wqaOpenKb', String(kbId)); } catch (ig) {}
  location.href = '/mangr/qnacd.do';
}

$(function(){ wdLoad(); wdQnaLoad(); });
</script>
