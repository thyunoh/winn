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
  <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2"></script>
  <link href="/css/winmc/style_comm.css?v=128" rel="stylesheet">    
  <style>
  </style>


  <div class="dashboard-wrapper">
  <div class="container_tong">
    <h3>정액환자 약제비율(비청구분)</h3>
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
	   <span for="inoutType">구분</span>
	   <div style="width: 80px;">
			<select class="custom-select" id="inoutType" style= "font-size:13px ;">
			    <option value="T" selected>전체</option>
			    <option value="I">입원</option>
			    <option value="O">외래</option>
		    </select>      
	    </div>
 	   <span for="medType">진료</span>
	   <div style="width: 80px;">
			<select class="custom-select" id="medType" style= "font-size:13px ;">
			    <option value="1" selected>의과</option>
			    <option value="2">치과</option>
			    <option value="3">한방</option>
			    <option value="0">전체</option>
		    </select>      
	    </div>
	   <span for="amtType">금액</span>
 	   <div style="width: 90px;">
			<select class="custom-select" id="amtType" style= "font-size:13px ;">
			    <option value="2" selected>청구액</option>
			    <option value="1">총액</option>
		    </select>      
	    </div>
      <button id="serBtn" class="btn btn-outline-primary text-black btn-sm" onclick="filterData()">
		  <i class="fas fa-search"></i> 검색
		</button>
		<button id="pdfBtn" class="btn btn-outline-primary text-black btn-sm" onclick="downloadPDF()">
		  <i class="fas fa-file-pdf"></i> PDF출력
		</button>
	<div id="loadingSpinner" style="display:none; position:fixed; top:50%; left:50%; transform:translate(-50%,-50%); z-index:3000; text-align:center; pointer-events:none;"><!-- 화면 중앙 오버레이: 차트/표를 밀어내지 않음 -->
	  <style>#loadingSpinner .wl-card{background:#fff;border-radius:14px;box-shadow:0 8px 28px rgba(30,60,120,.18);padding:22px 34px 18px;min-width:240px;text-align:center;}#loadingSpinner .wl-ring{width:46px;height:46px;margin:0 auto 12px;border-radius:50%;border:5px solid #e3ecfb;border-top-color:#2a7de1;border-right-color:#2a7de1;animation:wlSpin .8s linear infinite;}#loadingSpinner .wl-txt{font-size:14px;font-weight:600;color:#2b3a55;margin-bottom:10px;}#loadingSpinner .wl-bar{position:relative;height:4px;border-radius:2px;background:#e3ecfb;overflow:hidden;}#loadingSpinner .wl-bar span{position:absolute;top:0;left:-40%;width:40%;height:100%;border-radius:2px;background:linear-gradient(90deg,#5aa2f0,#2a7de1);animation:wlBar 1.1s ease-in-out infinite;}@keyframes wlSpin{to{transform:rotate(360deg);}}@keyframes wlBar{0%{left:-40%;}100%{left:100%;}}</style><div class="wl-card"><div class="wl-ring"></div><div class="wl-txt">데이터를 불러오는 중입니다...</div><div class="wl-bar"><span></span></div></div>
	</div> 
    </div>  
        <!-- 차트 영역 -->
    <div class="chart-box">
      <canvas id="costChart"></canvas>
    </div>
     
	<table id="dataTable" border="1" cellspacing="0" cellpadding="1" style="border-collapse: collapse; text-align: center;">
	  <thead>
	    <tr>
	      <th rowspan="2">진료과구분</th>
	      <th colspan="7">분류내용</th>
	    </tr>
	    <tr>
	      <th>청구액</th>
	      <th>건수</th>
	      <th>건당진료비</th>
	      <th>대비(%)</th>
	      <th>약제비용</th>
	      <th>약제비율</th>
	      <th>수순약제비율</th>
	    </tr>
	  </thead>
	  <tbody id="tableBody">

   	 </tbody>
  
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
 // ✅ 3자리마다 콤마 표시 함수 (한 번만 정의)
	  function numberWithCommas(x) {
	    return x?.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",") || "0";
	  }

    // ✅ 데이터 필터 함수
    function filterData() {
      const start     = document.getElementById('startMonth').value;
      const end       = document.getElementById('endMonth').value;
      const ioType    = document.getElementById('inoutType').value;
	  const medType   = document.getElementById('medType').value;
	  const amtType   = document.getElementById('amtType').value;      

      if (!start || !end) {
        alert("시작월과 종료월을 모두 선택해주세요.");
        return;
      }

      const formattedStart = start.replaceAll("-", "");
      const formattedEnd = end.replaceAll("-", "");
      const s_hospid = getCookie("s_hospid");
      $("#loadingSpinner").show(); // 로딩 표시
      $.ajax({
        type: 'post',
        url: '/tong/t_tong08List.do',
        data: { hospCd: s_hospid, ipwe : ioType ,startMonth: formattedStart, endMonth: formattedEnd 
        	   , medType : medType , amtType : amtType },
        dataType: "json",
	    success: function(data) {
		      const labels    = [];  
		      const costs     = [];
		      const counts    = [];
		      const percents  = []; 
		      const ycosts    = [];
		      const ypercents = []; 
	    	  const tableData = [];
		      data.forEach(item => {
			      labels.push(item.medName);
		          costs.push((item.totalAmt / 1000000).toFixed(2)); // 백만원 단위로 변환
		          counts.push((item.claimCount / 1000).toFixed(2)); // 천건 단위로 변환
		          percents.push(item.percentOfTotal);
		          ycosts.push((item.yakAmt / 1000000).toFixed(2)); // 백만원 단위로 변환
		          ypercents.push(item.percentOfAmt);
		    	 const row = [
		          item.medName ,
		          numberWithCommas(item.totalAmt),
		          numberWithCommas(item.claimCount),
		          numberWithCommas(item.avgAmt),
		          numberWithCommas(item.percentOfTotal),
		          numberWithCommas(item.yakAmt),
		          numberWithCommas(item.percentOfAmt) ,
		          numberWithCommas(item.yakPercentOfYakAmt)
		        ];
		        tableData.push({ row });
		      });
		      renderChart(labels, costs, counts , percents ,ycosts ,ypercents );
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
    function renderChart(labels, costs, counts, percents, ycosts, ypercents) {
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
    	          backgroundColor: 'rgba(135, 206, 250, 0.7)',
    	          datalabels: {
    	            anchor: 'end',
    	            align: 'end',
    	            formatter: (value, context) => percents[context.dataIndex] + '%',
    	            color: '#000',
    	            font: { weight: 'bold' }
    	          }
    	        },
    	        {
    	          type: 'bar',
    	          label: '약제비용 (백만원)',
    	          data: ycosts,
    	          yAxisID: 'y',
    	          backgroundColor: 'rgba(255, 99, 132, 0.6)',
    	          datalabels: {
    	            anchor: 'end',
    	            align: 'end',
    	            formatter: (value, context) => ypercents[context.dataIndex] + '%',
    	            color: '#000',
    	            font: { weight: 'bold' }
    	          }
    	        },
    	        {
    	          type: 'line',
    	          label: '건수 (천건)',
    	          data: counts,
    	          yAxisID: 'y1',
    	          borderColor: 'blue',
    	          backgroundColor: 'blue',
    	          tension: 0.3
    	        },
    	        {
    	          type: 'line',
    	          label: '약제비율 (%)',
    	          data: ypercents,
    	          yAxisID: 'y2',
    	          borderColor: 'red',
    	          backgroundColor: 'red',
    	          tension: 0.3
    	        }
    	      ]
    	    },
    	    options: {
    	      responsive: true,
    	      maintainAspectRatio: false,
    	      interaction: { mode: 'index', intersect: false },
    	      plugins: {
    	        datalabels: { display: true }
    	      },
    	      stacked: false,
    	      scales: {
    	        y: {
    	          type: 'linear',
    	          position: 'left',
    	          title: { display: true, text: '금액(백만원 / 십만원)' }
    	        },
    	        y1: {
    	          type: 'linear',
    	          position: 'right',
    	          title: { display: true, text: '건수(천건)' },
    	          grid: { drawOnChartArea: false }
    	        },
    	        y2: {
    	          type: 'linear',
    	          position: 'right',
    	          title: { display: true, text: '약제비율 (%)' },
    	          grid: { drawOnChartArea: false },
    	          ticks: { callback: value => `${value}%` },
    	          beginAtZero: true,
    	          display: true
    	        }
    	      }
    	    },
    	    plugins: [ChartDataLabels]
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

    const condBar = document.createElement('div');
    condBar.id = 'pdfCondBar';
    condBar.style.cssText = 'background:#f0f4f8; border:1px solid #ccc; border-radius:6px; padding:7px 14px; margin-bottom:8px; font-size:12px; color:#333; display:flex; gap:16px; flex-wrap:wrap; align-items:center;';
    const startVal = document.getElementById('startMonth').value || '';
    const endVal = document.getElementById('endMonth').value || '';
    condBar.innerHTML =
      '<span style="font-weight:bold; color:#1a56db;">조회조건</span>' +
      '<span>기간 : ' + startVal + ' ~ ' + endVal + '</span>' +
      '<span>구분 : ' + getSelectedText('inoutType') + '</span>' +
      '<span>진료 : ' + getSelectedText('medType') + '</span>' +
      '<span>금액 : ' + getSelectedText('amtType') + '</span>';
    filterBox.parentNode.insertBefore(condBar, filterBox.nextSibling);

    filterBox.style.display = 'none';
    spinner.style.display = 'none';
    element.style.transform = "scale(1.0)";
    element.style.transformOrigin = "top left";

    const opt = {
      margin: [8, 2, 2, 2],
      filename: '정액환자 약제비율(비청구분).pdf',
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
