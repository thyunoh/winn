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
    <h3>전문의별 전월비교 진료비</h3>
    <div class="filter-box">
       <span>적용년월</span>
       <div style="display:inline-flex; gap:2px;">
         <select id="endYear" class="custom-select" style="width:95px; font-size:13px; height:32px;"></select>
         <select id="endMonthSel" class="custom-select" style="width:78px; font-size:13px; height:32px;"></select>
       </div>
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
	   <div style="width: 70px;">
			<select class="custom-select" id="medType" style= "font-size:13px ;">
			    <option value="1" selected>의과</option>
			    <option value="2">치과</option>
			    <option value="3">한방</option>
			    <option value="0">전체</option>
		    </select>      
	    </div>
 	   <span for="jrType">행위</span>
	   <div style="width: 70px;">
			<select class="custom-select" id="jrType" style= "font-size:13px ;">
			    <option value="0" selected>전체</option>
			    <option value="1">정액</option>
			    <option value="2">행위</option>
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
	      <th rowspan="2">전문의구분</th>
	      <th colspan="8">분류내용</th>
	    </tr>
	    <tr>
	      <th>전월청구액</th>
	      <th>당월청구액</th>
	      <th>전월건수</th>
	      <th>당월건수</th>
	      <th>전월건당진료비</th>
	      <th>당월건당진료비</th>	      
	      <th>증감차액</th>
	      <th>대비(%)</th>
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
    var selY = document.getElementById('endYear');
    var selM = document.getElementById('endMonthSel');
    for (var y = curYear - 5; y <= curYear + 1; y++) {
      var o = document.createElement('option');
      o.value = y; o.text = y + '년';
      if (y === curYear) o.selected = true;
      selY.appendChild(o);
    }
    for (var m = 1; m <= 12; m++) {
      var o = document.createElement('option');
      o.value = ('0'+m).slice(-2); o.text = ('0'+m).slice(-2) + '월';
      if (m === curMonth) o.selected = true;
      selM.appendChild(o);
    }
    selY.onchange = syncEndMonth;
    selM.onchange = syncEndMonth;
    syncEndMonth();
    function syncEndMonth() {
      document.getElementById('endMonth').value = selY.value + '-' + selM.value;
    }
  })();

    let chart;
 // ✅ 3자리마다 콤마 표시 함수 (한 번만 정의)
	  function numberWithCommas(x) {
	    return x?.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",") || "0";
	  }

    // ✅ 데이터 필터 함수
    function filterData() {
      const end       = document.getElementById('endMonth').value;
      const ioType    = document.getElementById('inoutType').value;
	  const medType   = document.getElementById('medType').value;
	  const jrType    = document.getElementById('jrType').value;
	  const amtType   = document.getElementById('amtType').value;       

      if (!end) {
        alert("가준월을 선택해주세요.");
        return;
      }

      const formattedEnd = end.replaceAll("-", "");
      const s_hospid = getCookie("s_hospid");
      $("#loadingSpinner").show(); // 로딩 표시
      $.ajax({
        type: 'post',
        url: '/tong/t_tong07List.do',
        data: { hospCd: s_hospid, ipwe : ioType , endMonth: formattedEnd , 
        	   medType : medType , jrType : jrType , amtType : amtType },
        dataType: "json",
	    success: function(data) {
	       	  const labels     = [];  
	    	  const costsPrev  = [];
	    	  const costsCurr  = [];
	    	  const countsPrev = [];
	    	  const countsCurr = [];
	    	  const percents = [];  // ✅ 추가
	    	  const tableData = [];
		      data.forEach(item => {
		    	  labels.push(item.licenseNo + " (" + item.licenseName + ")");
 		    	// 백만원 단위
	    	    costsPrev.push((item.amtPrev / 1000000).toFixed(2));
	    	    costsCurr.push((item.amtCurr / 1000000).toFixed(2));

	    	    // 천건 단위
	    	    countsPrev.push((item.cntPrev / 1000).toFixed(2));
	    	    countsCurr.push((item.cntCurr / 1000).toFixed(2));

	    	    percents.push(item.percentVsPrev); // ✅ 퍼센트 값 추가
	    	    
		    	 const row = [
		    	  item.licenseNo + "(" + item.licenseName + ")",
		          numberWithCommas(item.amtPrev),
		          numberWithCommas(item.amtCurr),
		          numberWithCommas(item.cntPrev),
		          numberWithCommas(item.cntCurr),
		          numberWithCommas(item.avgPrev),
		          numberWithCommas(item.avgCurr),
		          numberWithCommas(item.amtDiff),
		          numberWithCommas(item.percentVsPrev)
		        ];
		        tableData.push({ row });
		      });
		      renderChart(labels, costsPrev, costsCurr, countsPrev, countsCurr, percents);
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
    function renderChart(labels, costsPrev, costsCurr, countsPrev, countsCurr ,percents) {
    	  const ctx = document.getElementById('costChart').getContext('2d');
    	  if (chart) chart.destroy();

    	  chart = new Chart(ctx, {
    	    type: 'bar',
    	    data: {
    	      labels: labels,
    	      datasets: [
    	        {
    	          type: 'bar',
    	          label: '전월 진료비 (백만원)',
    	          data: costsPrev,
    	          yAxisID: 'y',
    	          backgroundColor: 'rgba(173, 216, 230, 0.7)'
    	        },
    	        {
    	          type: 'bar',
    	          label: '당월 진료비 (백만원)',
    	          data: costsCurr,
    	          yAxisID: 'y',
    	          backgroundColor: 'rgba(0, 191, 255, 0.7)'
    	        },
    	        {
    	          type: 'line',
    	          label: '당월 건수 (천건)',
    	          data: countsPrev,
    	          yAxisID: 'y1',
    	          borderColor: 'gray',
    	          backgroundColor: 'gray',
    	          tension: 0.3
    	        },
    	        {
    	          type: 'line',
    	          label: '전월 건수 (천건)',
    	          data: countsCurr,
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
    	      interaction: {
    	        mode: 'index',
    	        intersect: false
    	      },
    	      plugins: {
    	        datalabels: {
    	          display: (context) => {
    	            // 오직 "당해년도 진료비" 막대(bar)에만 퍼센트 표시
    	            return context.dataset.label === '당해년도 진료비 (백만원)';
    	          },
    	          formatter: (value, context) => {
    	            return percents && percents[context.dataIndex]
    	              ? percents[context.dataIndex] + '%'
    	              : '';
    	          },
    	          anchor: 'end',
    	          align: 'end',
    	          color: '#000',
    	          font: {
    	            weight: 'bold'
    	          }
    	        },
    	        legend: {
    	          position: 'top'
    	        },
    	        tooltip: {
    	          mode: 'index',
    	          intersect: false
    	        }
    	      },
    	      stacked: false,
    	      scales: {
    	        y: {
    	          type: 'linear',
    	          position: 'left',
    	          title: {
    	            display: true,
    	            text: '진료비 (백만원)'
    	          }
    	        },
    	        y1: {
    	          type: 'linear',
    	          position: 'right',
    	          title: {
    	            display: true,
    	            text: '건수 (천건)'
    	          },
    	          grid: {
    	            drawOnChartArea: false
    	          }
    	        }
    	      }
    	    },
    	    plugins: [ChartDataLabels] // plugin 등록은 그대로 유지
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
    const endVal = document.getElementById('endMonth').value || '';
    condBar.innerHTML =
      '<span style="font-weight:bold; color:#1a56db;">조회조건</span>' +
      '<span>적용년월 : ' + endVal + '</span>' +
      '<span>구분 : ' + getSelectedText('inoutType') + '</span>' +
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
      filename: '전문의별 전월비교 진료비.pdf',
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
