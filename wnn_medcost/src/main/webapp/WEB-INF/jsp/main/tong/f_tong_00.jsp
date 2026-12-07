<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>  
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="decorator" uri="http://www.opensymphony.com/sitemesh/decorator" %>
<%@ taglib uri="http://www.opensymphony.com/sitemesh/page" prefix="page" %>
<%@ page import ="java.util.Date" %>



  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
  <link href="/css/winmc/style_comm.css?v=128" rel="stylesheet">
  <style>
  </style>
  <div class="dashboard-wrapper">
<style>/* 진료실적통계: 화면 높이에 맞춰 하단까지 채움 */ .container_tong{min-height:calc(100vh - 90px);} .container_tong .chart-box{height:max(550px, calc(100vh - 520px));}</style>
  <div class="container_tong">
    <h3>기간별 건수와 진료비 추이</h3>

    <!-- 검색 조건 -->
    <div class="filter-box">
		<span>시작년월</span>
		<div style="display:inline-flex; gap:2px;">
		  <select id="startYear" class="custom-select" style="width:95px; font-size:13px; height:32px;"></select>
		  <select id="startMonthSel" class="custom-select" style="width:78px; font-size:13px; height:32px;"></select>
		</div>
		<span>~</span>
		<span>종료년월</span>
		<div style="display:inline-flex; gap:2px;">
		  <select id="endYear" class="custom-select" style="width:95px; font-size:13px; height:32px;"></select>
		  <select id="endMonthSel" class="custom-select" style="width:78px; font-size:13px; height:32px;"></select>
		</div>
		<input type="hidden" id="startMonth" value="">
		<input type="hidden" id="endMonth" value="">
 	   <span for="medType">진료</span>
	   <div style="width: 80px;">
			<select class="custom-select" id="medType" style= "font-size:14px ;">
			    <option value="1" selected>의과</option>
			    <option value="2">치과</option>
			    <option value="3">한방</option>
			    <option value="0">전체</option>
		    </select>      
	    </div>
 	   <span for="jrType">행위</span>
	   <div style="width: 80px;">
			<select class="custom-select" id="jrType" style= "font-size:14px ;">
			    <option value="0" selected>전체</option>
			    <option value="1">정액</option>
			    <option value="2">행위</option>
		    </select>      
	    </div>
	   <span for="amtType">금액</span>
 	   <div style="width: 90px;">
			<select class="custom-select" id="amtType" style= "font-size:14px ;">
			    <option value="2" selected>청구액</option>
			    <option value="1">총액</option>
		    </select>      
	    </div>
		<!-- 검색 버튼 -->
		
		<button id="serBtn" class="btn btn-outline-primary text-black btn-sm" onclick="filterData()">
		  <i class="fas fa-search"></i> 검색
		</button>
		<button id="pdfBtn" class="btn btn-outline-primary text-black btn-sm" onclick="downloadPDF()">
		  <i class="fas fa-file-pdf"></i> PDF출력
		</button>
		
    </div>
	<div id="loadingSpinner" style="display:none; position:fixed; top:50%; left:50%; transform:translate(-50%,-50%); z-index:3000; text-align:center; pointer-events:none;"><!-- 화면 중앙 오버레이: 차트/표를 밀어내지 않음 -->
	  <style>#loadingSpinner .wl-card{background:#fff;border-radius:14px;box-shadow:0 8px 28px rgba(30,60,120,.18);padding:22px 34px 18px;min-width:240px;text-align:center;}#loadingSpinner .wl-ring{width:46px;height:46px;margin:0 auto 12px;border-radius:50%;border:5px solid #e3ecfb;border-top-color:#2a7de1;border-right-color:#2a7de1;animation:wlSpin .8s linear infinite;}#loadingSpinner .wl-txt{font-size:14px;font-weight:600;color:#2b3a55;margin-bottom:10px;}#loadingSpinner .wl-bar{position:relative;height:4px;border-radius:2px;background:#e3ecfb;overflow:hidden;}#loadingSpinner .wl-bar span{position:absolute;top:0;left:-40%;width:40%;height:100%;border-radius:2px;background:linear-gradient(90deg,#5aa2f0,#2a7de1);animation:wlBar 1.1s ease-in-out infinite;}@keyframes wlSpin{to{transform:rotate(360deg);}}@keyframes wlBar{0%{left:-40%;}100%{left:100%;}}</style><div class="wl-card"><div class="wl-ring"></div><div class="wl-txt">데이터를 불러오는 중입니다...</div><div class="wl-bar"><span></span></div></div>
	</div> 
    <!-- 차트 영역 -->
    <div class="chart-box">
      <canvas id="costChart"></canvas>
    </div>

    <!-- 표 영역 -->
    <table id="dataTable">
      <thead>
        <tr>
          <th rowspan="2">기간</th>
          <th colspan="3">전체</th>
          <th colspan="3">입원</th>
          <th colspan="3">외래</th>
        </tr>
        <tr>
          <th>건수</th><th>청구액</th><th>건당 진료비</th>
          <th>건수</th><th>청구액</th><th>건당 진료비</th>
          <th>건수</th><th>청구액</th><th>건당 진료비</th>
        </tr>
      </thead>
      <tbody id="tableBody"></tbody>
    </table>
  </div>




<script>
  // 년월 콤보 초기화
  (function() {
    var now = new Date();
    var curYear = now.getFullYear();
    var curMonth = now.getMonth() + 1;
    var yearIds = ['startYear','endYear'];
    var monthIds = ['startMonthSel','endMonthSel'];
    var hiddenIds = ['startMonth','endMonth'];
    var defaultMonths = [1, curMonth]; // 시작: 1월, 종료: 현재월
    for (var k = 0; k < yearIds.length; k++) {
      var selY = document.getElementById(yearIds[k]);
      var selM = document.getElementById(monthIds[k]);
      for (var y = curYear - 5; y <= curYear + 1; y++) {
        var o = document.createElement('option');
        o.value = y; o.text = y + '년';
        if (y === curYear) o.selected = true;
        selY.appendChild(o);
      }
      for (var m = 1; m <= 12; m++) {
        var o = document.createElement('option');
        o.value = ('0'+m).slice(-2); o.text = ('0'+m).slice(-2) + '월';
        if (m === defaultMonths[k]) o.selected = true;
        selM.appendChild(o);
      }
      selY.onchange = syncMonthCombos;
      selM.onchange = syncMonthCombos;
    }
    syncMonthCombos();
    function syncMonthCombos() {
      for (var i = 0; i < yearIds.length; i++) {
        var yv = document.getElementById(yearIds[i]).value;
        var mv = document.getElementById(monthIds[i]).value;
        document.getElementById(hiddenIds[i]).value = yv + '-' + mv;
      }
    }
  })();

  let chart;

  function numberWithCommas(x) {
    return x?.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",") || "0";
  }

  function filterData() {
	  const start     = document.getElementById('startMonth').value;
	  const end       = document.getElementById('endMonth').value;
	  const medType   = document.getElementById('medType').value;
	  const jrType    = document.getElementById('jrType').value;
	  const amtType   = document.getElementById('amtType').value;
	  if (!start || !end) {
	    alert("시작월과 종료월을 모두 선택해주세요.");
	    return;
	  }
	  const formattedStart = start.replaceAll("-", "");
	  const formattedEnd   = end.replaceAll("-", "");

	  console.log(formattedStart); // 202501
	  console.log(formattedEnd);   // 202502
	  let s_hospid = getCookie("s_hospid") ;
	  $("#loadingSpinner").show(); // 로딩 표시
	  $.ajax({
		type: 'post',
		url: '/tong/t_tong00List.do',
		data: { hospCd : s_hospid , startMonth: formattedStart, endMonth: formattedEnd  
			  , medType : medType , jrType : jrType , amtType : amtType },
	    dataType: "json",
	    success: function(data) {
	      const labels = [];  
	      const costs = [];
	      const counts = [];
	      const tableData = [];

	      data.forEach(item => {
	        labels.push(item.dateYm);
	        costs.push(parseInt(item.totalAmt / 1000000)); //백만원가준  
	        counts.push(parseInt(item.totalCount / 1000)); //천건기준 

	        const row = [
	          item.dateYm,
	          numberWithCommas(item.totalCount),
	          numberWithCommas(item.totalAmt),
	          numberWithCommas(item.totalAvgAmt),
	          numberWithCommas(item.ipCount),
	          numberWithCommas(item.ipAmt),
	          numberWithCommas(item.ipAvgAmt),
	          numberWithCommas(item.opCount),
	          numberWithCommas(item.opAmt),
	          numberWithCommas(item.opAvgAmt)
	        ];
	        tableData.push({ row });
	      });

	      renderChart(labels, costs, counts);
	      renderTable(tableData);
	    },
	    error: function(xhr, status, error) {
	      console.error("에러 발생:", error);
	      alert("데이터를 가져오는 데 실패했습니다.");
	    },
	    complete: function() {
	       $("#loadingSpinner").hide(); // 작업 완료 후 로딩 숨김
	    }
	  });
	}

  function renderChart(labels, costs, counts) {
    const ctx = document.getElementById('costChart').getContext('2d');
    if (chart) chart.destroy();
    chart = new Chart(ctx, {
      type: 'bar',
      data: {
        labels: labels,
        datasets: [
          {
            type: 'bar',
            label: '진료비 (백만원)',
            data: costs,
            yAxisID: 'y',
            backgroundColor: 'rgba(135, 206, 250, 0.7)'
          },
          {
            type: 'line',
            label: '건수 (천건)',
            data: counts,
            yAxisID: 'y1',
            borderColor: 'blue',
            backgroundColor: 'blue',
            tension: 0.3
          }
        ]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        interaction: { mode: 'index', intersect: false },
        stacked: false,
        scales: {
          y: {
            type: 'linear',
            position: 'left',
            title: { display: true, text: '진료비(백만원)' }
          },
          y1: {
            type: 'linear',
            position: 'right',
            title: { display: true, text: '건수(천건)' },
            grid: { drawOnChartArea: false }
          }
        }
      }
    });
  }

  function renderTable(data) {
    const tbody = document.getElementById('tableBody');
    tbody.innerHTML = '';
    data.forEach(rowData => {
      const tr = document.createElement('tr');
      rowData.row.forEach(cell => {
        const td = document.createElement('td');
        td.textContent = cell;
        tr.appendChild(td);
      });
      tbody.appendChild(tr);
    });
  }

  function getSelectedText(id) {
    const el = document.getElementById(id);
    return el ? el.options[el.selectedIndex].text : '';
  }

  function downloadPDF() {
    const pdfBtn = document.getElementById('pdfBtn');
    if (pdfBtn.disabled) return;
    pdfBtn.disabled = true;

    const filterBox = document.querySelector(".filter-box");
    const spinner = document.getElementById('loadingSpinner');
    const element = document.querySelector(".container_tong");

    // 조건 요약 바 생성
    const condBar = document.createElement('div');
    condBar.id = 'pdfCondBar';
    condBar.style.cssText = 'background:#f0f4f8; border:1px solid #ccc; border-radius:6px; padding:7px 14px; margin-bottom:8px; font-size:12px; color:#333; display:flex; gap:16px; flex-wrap:wrap; align-items:center;';
    const startVal = document.getElementById('startMonth').value || '';
    const endVal = document.getElementById('endMonth').value || '';
    condBar.innerHTML =
      '<span style="font-weight:bold; color:#1a56db;">조회조건</span>' +
      '<span>기간 : ' + startVal + ' ~ ' + endVal + '</span>' +
      '<span>진료 : ' + getSelectedText('medType') + '</span>' +
      '<span>행위 : ' + getSelectedText('jrType') + '</span>' +
      '<span>금액 : ' + getSelectedText('amtType') + '</span>';
    filterBox.parentNode.insertBefore(condBar, filterBox.nextSibling);

    filterBox.style.display = 'none';
    spinner.style.display = 'none';
    element.style.transform = "scale(1.0)";
    element.style.transformOrigin = "top left";

    const opt = {
      margin: [8, 2, 2, 2],
      filename: '기간별 건수와 진료비 추이.pdf',
      image: { type: 'jpeg', quality: 1 },
      html2canvas: { scale: 2, useCORS: true, scrollY: 0 },
      
      jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
    };

    {
    html2pdf().set(opt).from(element).save().then(() => {
    }).catch(function(err) {
      console.error("PDF 생성 오류:", err);
      alert("PDF 생성에 실패했습니다.");
    }).finally(function() {
      element.style.transform = "";
      filterBox.style.display = '';
      const bar = document.getElementById('pdfCondBar');
      if (bar) bar.remove();
      pdfBtn.disabled = false;
    });
    }
  }
</script>

</div>
