<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>  
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="decorator" uri="http://www.opensymphony.com/sitemesh/decorator" %>
<%@ taglib uri="http://www.opensymphony.com/sitemesh/page" prefix="page" %>
<%@ page import ="java.util.Date" %>
<!-- Customized Bootstrap Stylesheet -->
<link href="/css/winmc/style_comm.css?v=126"  rel="stylesheet">
    <!-- DataTables CSS -->
    <style>
  
    </style>
		<!-- ============================================================== -->
        <!-- Main Form start -->
        <!-- ============================================================== -->
		<div class="dashboard-wrapper">
            <div class="container-fluid  dashboard-content">
                <div class="row">
                    <!-- ============================================================== -->
                    <!-- data table start -->
                    <!-- ============================================================== -->                    
                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                        <div class="card">                        	
                            <div class="card-body">  
	                            <div class="form-row mb-2">
                                    <div class="col-sm-4">
                                        <div class="input-group">
                                             <input id="findData" type="text" class="form-control" placeholder="3글자 이상 입력 후 [ enter ]" 
                                                                                                 onkeyup="findEnterKey()" oninput="findField(this)">
                                             <div class="input-group-append">
                                                 <button type="button" class="btn btn-rounded btn-primary"  onClick="fn_FindData()">조회. <i class="fas fa-search"></i></button>
                                             </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">                                    
                                         <div class="btn-group ml-auto">
                                            <button class="btn btn-outline-dark" data-toggle="tooltip" data-placement="top" title=""            onClick="fn_re_load()">재조회. <i class="fas fa-binoculars"></i></button>
                                            <button class="btn btn-outline-dark btn-insert " data-toggle="tooltip" data-placement="top" title="신규 Data 입력" onClick="modal_Open('I')">입력. <i class="far fa-edit"></i></button>                                            
                                            <button class="btn btn-outline-dark btn-update" data-toggle="tooltip" data-placement="top" title="선택 Data 수정" onClick="modal_Open('U')">수정. <i class="far fa-save"></i></button>                                            
                                            <button class="btn btn-outline-dark btn-delete" data-toggle="tooltip" data-placement="top" title="선택 Data 삭제" onClick="modal_Open('D')">삭제. <i class="far fa-trash-alt"></i></button>                                             
                                            <button class="btn btn-outline-dark btn-delete" data-toggle="tooltip" data-placement="top" title="체크 Data 삭제" onClick="fn_findchk()">체크삭제. <i class="far fa-calendar-check"></i></button>
                                            <button  class="btn btn-outline-success" data-toggle="tooltip" data-placement="top" title="엑셀 파일 업로드" onClick="excelUpload_Open()">엑셀업로드. <i class="fas fa-file-excel"></i></button>
                                            <button class="btn btn-outline-dark" data-toggle="tooltip" data-placement="top" title="화면 Size 확대.축소" id="fullscreenToggle">화면확장축소. <i class="fas fa-expand" id="fullscreenIcon"></i></button>
                                        </div>
                                    </div>
                                </div>
                            	
                                <!-- 
                              	display: 기본 DataTables 스타일을 적용합니다.
								nowrap: 셀 내용이 한 줄로 표시되도록 하며, 필요한 경우 가로 스크롤을 생성합니다.
								stripe: 짝수/홀수 행에 다른 배경색을 적용하여 가독성을 높입니다.
								hover: 마우스를 올린 행의 배경색을 변경하여 강조합니다.
								compact: 테이블의 패딩을 줄여 더 조밀한 레이아웃을 만듭니다.
								cell-border: 셀 주위에 테두리를 추가합니다.
								row-border: 행 사이에 테두리를 추가합니다.
								order-column: 정렬된 열을 시각적으로 강조합니다.
								responsive: 반응형 디자인을 적용하여 작은 화면에서도 잘 보이도록 합니다.
                                -->
								<div style="width: 100%;">							    
								    <table id="tableName" class="display nowrap stripe hover cell-border  order-column responsive">
								        
								    </table>
								</div>
                            </div>
                        </div>
                    </div>
                    <!-- ============================================================== -->
                    <!-- data table end   -->
                    <!-- ============================================================== -->
			</div>                
		  </div>
		</div>        
		<!-- ============================================================== -->
        <!-- modal form start -->
        <!-- ============================================================== -->        
	    <div class="modal fade" id="modalName" tabindex="-1" data-backdrop="static" role="dialog" aria-hidden="false" data-keyboard="false">
	      <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable"   role="dialog" style="position:absolute; top:50%; left:50%; 
	                                                   transform:translate(-50%, -50%); width:50vw; max-width:50vw;max-height: 50vh;">
	        <div class="modal-content" style="height: 60%;display: flex;flex-direction: column;">
	          <div class="modal-header bg-light">
		            <h6 class="modal-title" id="modalHead"></h6> 
	              <!-- ============================================================== -->
	              <!-- button start -->
	              <!-- ============================================================== -->                  
	              <div class="form-row">
	                  <div class="col-sm-12 mb-2" style="text-align:right;"> 
	                    <button id="form_btn_new" type="submit" class="btn btn-outline-dark"   onClick="fn_Potion()">센터. <i class="far fa-object-group"></i></button>
	                    <button id="form_btn_ins" type="submit" class="btn btn-outline-info    btn-insert"  onClick="fn_Insert()">입력. <i class="far fa-edit"></i></button>
					    <button id="form_btn_udt" type="submit" class="btn btn-outline-success btn-update"  onClick="fn_Update()">수정. <i class="far fa-save"></i></button>
	   				    <button id="form_btn_del" type="submit" class="btn btn-outline-danger  btn-delete"  onClick="fn_Delete()">삭제. <i class="far fa-trash-alt"></i></button>
	   				    <button type="button" class="btn btn-outline-dark" data-dismiss="modal" onClick="modalMainClose()">닫기 <i class="fas fa-times"></i></button>
	                 </div>                      
	              </div>
	              <!-- ============================================================== -->
	              <!-- end button -->
	              <!-- ============================================================== -->   
	          </div>
	          <div class="modal-body" style="text-align: left;flex: 1;overflow-y: auto;">	          
                <!-- ================================================================== -->		          
                <div id="inputZone">                
                	<!-- ============================================================== -->
                    <!-- text input 1개 start -->
                    <!-- ============================================================== -->
                    <input type="hidden" id="regUser" name="regUser" value="">
                    <input type="hidden" id="updUser" name="updUser" value="">
                    <input type="hidden" id="regIp"   name="regIp"   value="">
                    <input type="hidden" id="updIp"   name="updIp "  value= "">
                    <div class="form-group row ">
                        <label for="diagCode" class="col-2 col-lg-2 col-form-label text-left">진단코드</label>
                        <div class="col-2 col-sm-2">
                            <input id="diagCode" name="diagCode" type="text" class="form-control is-invalid text-left" required placeholder="진단코드]">
                        </div>
	                   <label for="startDt" class="col-2 col-lg-2 col-form-label text-left">시작일자</label>
	                   <div class="col-2 col-lg-2">                                       
	                      <input id="startDt" name="startDt" type="text" class="form-control date1-inputmask" required placeholder="yyyy-mm-dd" >
	                   </div>
                       <label for="genderType" class="col-2 col-lg-2 col-form-label text-left">남녀구분</label>
                       <div class="col-2 col-lg-2">  
						  <select id="genderType" name="genderType" class="custom-select" oninput="findField(this)" style="height:35px; font-size:14px;">
						     <option selected value= "" >구분 1</option> 
						  </select>
	                   </div>
                    </div>
                    <div class="form-group row g-0 mb-0">
                        <label for="korDiagName" class="col-2 col-sm-2 col-form-label text-left">한글진단명</label>
                        <div class="col-10 col-sm-10">
                            <input id="korDiagName" name="korDiagName" type="text" class="form-control text-left" placeholder="한글진단명을 입력하세요">
                        </div>
                    </div>
					<div class="form-group row g-0 mb-0">
					    <label for="engDiagName" class="col-2 col-sm-2 col-form-label text-left">영문진단명</label>
					    <div class="col-10 col-sm-10">
					        <textarea id="engDiagName" name="engDiagName" data-parsley-trigger="change" placeholder="영문진단명을 입력하세요"
					                autocomplete="off" class="form-control" rows="3"></textarea>
					    </div>
					</div>                     
                    <div class="form-group row">
                        <label for="infectType" class="col-2 col-lg-2 col-form-label text-left">법정전염병</label>
                        <div class="col-4 col-lg-4">
                            <input id="infectType" name="infectType" type="text"  class="form-control"  placeholder="">
                        </div>
                        <label for="diagType" class="col-2 col-lg-2 col-form-label text-left">상병구분</label>
                        <div class="col-4 col-lg-4">
                            <input id="diagType"   name="diagType"  type="text" class="form-control"   placeholder="" >
                        </div>
                    </div>
                    <div class="form-group row">
                        <label for="minAge" class="col-2 col-lg-2 col-form-label text-left">하한연령</label>
                        <div class="col-4 col-lg-4">
                            <input id="minAge"     name="minAge"   value = "0"  type="number" class="form-control" style="text-align: right;" placeholder="">
                        </div>
                        <label for="maxAge" class="col-2 col-lg-2 col-form-label text-left">상한연령</label>
                        <div class="col-4 col-lg-4">
                            <input id="maxAge"     name="maxAge"   value = "999"    type="number"    class="form-control"  style="text-align: right;" placeholder="">
                        </div>
                    </div>
                     <div class="form-group row">
                        <label for="vcode" class="col-2 col-lg-2 col-form-label text-left">특정코드</label>
                        <div class="col-2 col-lg-2">
                            <input id="vcode" name="vcode"  type="text" class="form-control"  placeholder="">
                        </div>
                        <label for="icd10Code" class="col-2 col-lg-2 col-form-label text-left">ICD10</label>
                        <div class="col-2 col-lg-2">
                            <input id="icd10Code" name="icd10Code"  type="text" class="form-control"  placeholder="">
                        </div>
                        <label for="endDt" class="col-2 col-lg-2 col-form-label text-left">적용종료일</label>
                        <div class="col-2 col-lg-2">
                            <input id="endDt" name="endDt"  type="text" class="form-control date1-inputmask" placeholder="yyyy-mm-dd">
                            
                        </div>   
                    </div>
 
                <!-- ============================================================== -->
                <!-- end form 수정해야 될 곳 -->
                <!-- ============================================================== -->
	          </div>
	          <div class="modal-footer">
	          </div>
	        </div>
	      </div>
	    </div>
	    </div>
        <!-- ============================================================== -->
        <!-- modal form end -->
        <!-- ============================================================== -->

        <!-- ============================================================== -->
        <!-- Excel Upload modal start -->
        <!-- ============================================================== -->
	    <div class="modal fade" id="excelUploadModal" tabindex="-1" data-backdrop="static" role="dialog" aria-hidden="false" data-keyboard="false">
	      <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" role="dialog" style="position:absolute; top:50%; left:50%;
	                                                   transform:translate(-50%, -50%); width:90vw; max-width:90vw;max-height: 90vh;">
	        <div class="modal-content" style="height: 90%;display: flex;flex-direction: column;">
	          <div class="modal-header bg-light">
	            <h6 class="modal-title">엑셀 업로드 (상병자료)</h6>
                <div class="form-row">
                  <div class="col-sm-12 mb-2" style="text-align:right;">
                    <button type="button" class="btn btn-outline-primary" onClick="fn_ExcelSaveAll()">전체저장 <i class="fas fa-save"></i></button>
                    <button type="button" class="btn btn-outline-success" onClick="fn_ExcelSaveSelected()">선택저장 <i class="far fa-save"></i></button>
                    <button type="button" class="btn btn-outline-dark" data-dismiss="modal" onClick="excelUpload_Close()">닫기 <i class="fas fa-times"></i></button>
                  </div>
                </div>
	          </div>
	          <div class="modal-body" style="text-align: left; flex: 1; overflow-y: auto;">
                <div class="form-group row mb-2">
                    <label class="col-1 col-form-label text-left">엑셀파일</label>
                    <div class="col-5">
                        <input type="file" id="excelFileInput" class="form-control" accept=".xlsx,.xls" style="height:35px; font-size:14px;">
                    </div>
                    <div class="col-2">
                        <button type="button" class="btn btn-outline-primary" onClick="fn_ExcelPreview()">미리보기 <i class="fas fa-eye"></i></button>
                    </div>
                    <div class="col-3">
                        <span id="excelRowCount" class="badge badge-info" style="font-size:14px; line-height:35px;"></span>
                    </div>
                </div>
                <div class="form-group row mb-2">
                    <label class="col-1 col-form-label text-left">중복시</label>
                    <div class="col-11" style="padding-top:7px;">
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="checkbox" id="excelDupOverwrite" checked>
                            <label class="form-check-label" for="excelDupOverwrite">덮어쓰기 (기존 전체 비활성화 후 엑셀 데이터로 신규 입력)</label>
                        </div>
                    </div>
                </div>
                <!-- 컬럼 매핑 영역 -->
                <div id="excelMappingZone" class="form-group row mb-2" style="display:none;">
                    <div class="col-12">
                        <div class="alert alert-info p-2 mb-2" style="font-size:13px;">
                            엑셀 헤더를 DB 컬럼에 매핑하세요. 자동매핑 후 필요시 수정 가능합니다.
                        </div>
                        <div id="mappingFields" class="form-row" style="flex-wrap:wrap;"></div>
                    </div>
                </div>
                <!-- 미리보기 검색 영역 -->
                <div id="excelPreviewSearchBar" class="form-group row mb-2" style="display:none;">
                    <label class="col-1 col-form-label text-left">검색</label>
                    <div class="col-3">
                        <select id="excelSearchColumn" class="custom-select" style="height:32px; font-size:13px;">
                            <option value="">전체 컬럼</option>
                        </select>
                    </div>
                    <div class="col-5">
                        <input type="text" id="excelSearchKeyword" class="form-control" placeholder="검색어 입력 (Enter)" style="height:32px; font-size:13px;">
                    </div>
                    <div class="col-3">
                        <button type="button" class="btn btn-sm btn-outline-primary" onClick="fn_ExcelPreviewSearch()">검색 <i class="fas fa-search"></i></button>
                        <button type="button" class="btn btn-sm btn-outline-secondary" onClick="fn_ExcelPreviewSearchReset()">초기화</button>
                        <span id="excelSearchResultCount" class="ml-2" style="font-size:12px; color:#666;"></span>
                    </div>
                </div>
                <!-- 미리보기 테이블 -->
                <div style="width: 100%; overflow-x: auto;">
                    <table id="excelPreviewTable" class="display nowrap stripe hover cell-border compact" style="width:100%; font-size:12px;">
                    </table>
                </div>
	          </div>
	          <div class="modal-footer">
	          </div>
	        </div>
	      </div>
	    </div>
        <!-- ============================================================== -->
        <!-- Excel Upload modal end -->
        <!-- ============================================================== -->

		<!-- ============================================================== -->
		<!-- 기본 초기화 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		
		// 안해도 상관없음, 단 getElementById를 변경하면 꼭해야됨
		// Form마다 수정해야 될 부분 시작
		var tableName = document.getElementById('tableName');
		tableName.style.display = 'none';		
		var modalName = document.getElementById('modalName');
		var modalHead = document.getElementById('modalHead');
		modalHead.innerText = "...";
		var inputZone = document.getElementById('inputZone');
		// Form마다 수정해야 될 부분 종료
		
		// Form마다 조회 조건 변경 시작
		var findTxtln  = 3;    // 조회조건시 글자수 제한 / 0이면 제한 없음
		var firstflag  = false; // 첫음부터 Find하시려면 false를 주면됨
		var findValues = [];
		// 조회조건이 있으면 설정하면됨 / 조건 없으면 막으면 됨
		// 글자수조건 있는건 1개만 설정가능 chk: true 아니면 모두 flase
		// 조회조건은 필요한 만큼 추가사용 하면됨.
		findValues.push({ id: "findData", val: "B00",  chk: true  });
		//Form마다 조회 조건 변경 종료
		
		// 초기값 설정
		var mainFocus = 'findData'; // Main 화면 focus값 설정, Modal은 따로 Focus 맞춤
		var edit_Data = null;
		var dataTable = new DataTable();
		dataTable.clear();
		
		<!-- ============================================================== -->
		<!-- 공통코드 Setting Start -->
		<!-- ============================================================== -->
		var list_flag = ['Z'];     										// 대표코드, ['Z','X','Y'] 여러개 줄 수 있음
		//  list_code, select_id, firstnull는 갯수가 같아야함. firstnull의 마지막이 'N'이면 생략가능, 하지만 쌍으로 맞추는게 좋음 
		var list_code = ['GENDER'];     // 구분코드 필요한 만큼 선언해서 사용
		var select_id = ['genderType'];     // 구분코드 데이터 담길 Select (ComboBox ID) 
		var firstnull = ['Y'];                              // Y 첫번째 Null,이후 Data 담김 / N 바로 Data 담김 
		<!-- ============================================================== -->
		<!-- 공통코드 Setting End -->
		<!-- ============================================================== -->
		var format_convert = ['startDt','endDt'] ; //날자에서 '-' '/' 제외설정   
		
		<!-- ============================================================== -->
		<!-- Table Setting Start -->
		<!-- ============================================================== -->
		var gridColums = [];
		var btm_Scroll = true;   		// 하단 scroll여부 - scrollX
		var auto_Width = true;   		// 열 너비 자동 계산 - autoWidth
		var page_Hight = 'calc(100vh - 290px)'; // 650 → 화면 높이에 맞춤 (하단 빈공간 채움). Page 길이보다 Data가 많으면 자동 scroll - scrollY
		var p_Collapse = false;  		// Page 길이까지 auto size - scrollCollapse
		
		var datWaiting = true;   		// Data 가져오는 동안 대기상태 Waiting 표시 여부
		var page_Navig = true;   		// 페이지 네비게이션 표시여부 
		var hd_Sorting = true;   		// Head 정렬(asc,desc) 표시여부
		var info_Count = true;   		// 총건수 대비 현재 건수 보기 표시여부 
		var searchShow = true;   		// 검색창 Show/Hide 표시여부
		var showButton = true;   		// Button (복사, 엑셀, 출력)) 표시여부
		
		var copyBtn_nm = '복사.';
		var copy_Title = 'Copy Title';		
		var excelBtnnm = '엑셀.';
		var excelTitle = 'Excel Title';
		var excelFName = "파일명_";		// Excel Download시 파일명
		var printBtnnm = '출력.';
		var printTitle = 'Print Title';
        
		var find_Enter = false;  		// 검색창 바로바로 찾기(false) / Enter후 찾기(true)
		var row_Select = true;   		// Page내 Data 선택시 선택 row 색상 표시
		
		var colPadding = '0.2px'   		// 행 높이 간격 설정
		var data_Count = [30 , 50, 70, 100, 150, 200];  // Data 보기 설정
		var defaultCnt = 30;                      // Data Default 갯수
		
		
		//  DataTable Columns 정의, c_Head_Set, columnsSet갯수는 항상 같아야함.
		var c_Head_Set = ['진단코드','시작적용일','한글명','영문명','성별구분','법정감염병구분','상병구분','ICD10' ,'특정코드','종료일'  ];
		var columnsSet = [  // data 컬럼 id는 반드시 DTO의 컬럼,Modal id는 일치해야 함 (조회시)
	        				// name 컬럼 id는 반드시 DTO의 컬럼 일치해야 함 (수정,삭제시), primaryKey로 수정, 삭제함.
	        				// dt-body-center, dt-body-left, dt-body-right	        				
	        				{ data: 'diagCode',   visible: true,  className: 'dt-body-center', width: '100px',  name: 'keyDiagCode', primaryKey: true },
	        				// getFormat 사용시 
	        				{ data: 'startDt',    visible: true,  className: 'dt-body-center', width: '100px',  name: 'keyStartDt', primaryKey: true,
	                          	render: function(data, type, row) {
		            				if (type === 'display') {
		            					return getFormat(data,'d1')
		                			}
		                			return data;
	            				}
	        				},
	        				{ data: 'korDiagName',  visible: true,  className: 'dt-body-left'  , width: '300px',  },
	        				{ data: 'engDiagName',  visible: true,  className: 'dt-body-left'  , width: '300px',  },	        				
					        { data: 'genderType' ,   visible: true,  className: 'dt-body-center', width: '100px',  },
					        { data: 'infectType' ,   visible: true,  className: 'dt-body-center', width: '100px',  },
					        { data: 'diagType'   ,   visible: true,  className: 'dt-body-left'  , width: '300px',  } ,
					        // getFormat 사용시
					        { data: 'icd10Code'  ,   visible: true,  className: 'dt-body-center', width: '100px',  },
					        { data: 'vcode'       ,   visible: true,  className: 'dt-body-center', width: '100px',  },
					        { data: 'endDt'      ,   visible: true,  className: 'dt-body-center', width: '100px',    
					            render: function(data, type, row) {
					            	if (type === 'display') {
					            		return getFormat(data,'d1')
					                }
					                return data;
					            }
					        }
					    ];
		
		var s_CheckBox = true;   		           	 // CheckBox 표시 여부
        var s_AutoNums = true;   		             // 자동순번 표시 여부
        
		// 초기 data Sort,  없으면 []
		var muiltSorts = [
							['diagCode', 'asc' ],    // 오름차순 정렬
            				['startDt', 'desc']     // 내림차순 정렬
        				 ];
        // Sort여부 표시를 일부만 할 때 개별 id, ** 전체 적용은 '_all'하면 됩니다. ** 전체 적용 안함은 []        				 
		var showSortNo = ['diagCode','korDiagName'];                   
		// Columns 숨김 columnsSet -> visible로 대체함 hideColums 보다 먼제 처리됨 ( visible를 선언하지 않으면 hideColums컬럼 적용됨 )	
		var hideColums = [];             // 없으면 []; 일부 컬럼 숨길때		
		var txt_Markln = 20;                       				 // 컬럼의 글자수가 설정값보다 크면, 다음은 ...로 표시함
		// 글자수 제한표시를 일부만 할 때 개별 id, ** 전체 적용은 '_all'하면 됩니다. ** 전체 적용 안함은 []
		var markColums = ['korDiagName','engDiagName'];
		var mousePoint = 'pointer';                				 // row 선택시 Mouse모양
		<!-- ============================================================== -->
		<!-- Table Setting End -->
		<!-- ============================================================== -->
		
		window.onload = function() { 
			find_Check();
		    comm_Check();
		};

		// find_data` 입력 필드에서 Enter 키 이벤트를 강제 실행하는 함수
		function triggerEnterKey() {
		    let findDataInput = document.getElementById("findData");
		    if (findDataInput) {
		        findDataInput.focus(); // 자동 포커스 설정
		        // 가짜 'Enter' 키 이벤트 생성하여 `findEnterKey()` 실행
		        let enterEvent = new KeyboardEvent("keyup", { key: "Enter" });
		        findDataInput.dispatchEvent(enterEvent);
		        console.log("🔍 Enter 키 자동 실행 완료!");
		    }
		}
	
		</script>
		<!-- ============================================================== -->
		<!-- 기본 초기화 End -->
		<!-- ============================================================== -->
    	
		<!-- ============================================================== -->
		<!-- 화면 Size변경 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		const fullscreenToggle = document.getElementById('fullscreenToggle');
		const fullscreenIcon   = document.getElementById('fullscreenIcon');
		
		fullscreenToggle.addEventListener('click', toggleFullscreen);
		
		function toggleFullscreen() {
			if (!document.fullscreenElement) {
				
				if (document.documentElement.requestFullscreen) {
				    document.documentElement.requestFullscreen();
				} else if (document.documentElement.webkitRequestFullscreen) {
				    document.documentElement.webkitRequestFullscreen();
				} else if (document.documentElement.msRequestFullscreen) {
				    document.documentElement.msRequestFullscreen();
				}
				fullscreenIcon.classList.replace('fa-expand', 'fa-compress');
			  
			} else {
				if (document.exitFullscreen) {
				    document.exitFullscreen();
				} else if (document.webkitExitFullscreen) {
				    document.webkitExitFullscreen();
				} else if (document.msExitFullscreen) {
				    document.msExitFullscreen();
				}
				fullscreenIcon.classList.replace('fa-compress', 'fa-expand');
			}
		}
		document.addEventListener('fullscreenchange', updateIcon);
		document.addEventListener('webkitfullscreenchange', updateIcon);
		document.addEventListener('msfullscreenchange', updateIcon);
		
		function updateIcon() {
		    if (document.fullscreenElement) {
		        fullscreenIcon.classList.replace('fa-expand', 'fa-compress');
		    } else {
		        fullscreenIcon.classList.replace('fa-compress', 'fa-expand');
		    }
		}
		</script>
		<!-- ============================================================== -->
		<!-- 화면 Size변경 End -->
		<!-- ============================================================== -->
		
		<!-- ============================================================== -->
		<!-- modal Form 띄우기 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		function modal_key_hidden(flag) {	
	        const diagCodeInput     = document.getElementById("diagCode");
	        const startDtInput      = document.getElementById("startDt");

	        const inputs = [diagCodeInput, startDtInput];
	        if (flag !== 'I') {
		        const isReadOnly = flag !== 'I';
		        inputs.forEach(input => {
		            if (input) { // 요소가 존재하는지 확인
		                input.readOnly = isReadOnly;
		            }
		        });
		    }else{
		        const isReadOnly = flag == 'N';
		        inputs.forEach(input => {
		            if (input) { // 요소가 존재하는지 확인
		                input.readOnly = isReadOnly;
		            }
		        });		    	
		    }
		}
		function modal_Open(flag) {	
			let modal_OpenFlag = true;
			const insertButton = document.getElementById('form_btn_ins');
		    const updateButton = document.getElementById('form_btn_udt');
		    const deleteButton = document.getElementById('form_btn_del');
    
		    // Hide all
		    insertButton.style.display = 'none';
		    updateButton.style.display = 'none';
		    deleteButton.style.display = 'none';
		
		    // Show button
		    switch (flag) {
		        case 'I': // Show Insert button
		            insertButton.style.display = 'inline-block';
		            modalHead.innerText  = "입력 모드입니다" ; 
		            break;
		        case 'U': // Show Update button
		            updateButton.style.display = 'inline-block';
		            modalHead.innerText  = "수정 모드입니다" ;
		            break;
		        case 'D': // Show Delete button
		            deleteButton.style.display = 'inline-block';
		            modalHead.innerText  = "삭제 모드입니다" ;
		            break;
		    }    
		    applyAuthControl(); //권한관리 (입력수정삭제 ) 모달뛰우기전 		
		    formValClear(inputZone.id);
		    
			if (flag !== 'I'){ 
				// 수정.삭제 모드 (대상확인)
				if (edit_Data) {
					// Value Setting
					formValueSet(inputZone.id,edit_Data);
					
				} else {
					modal_OpenFlag = false;
					messageBox("1","<h5>작업 할 Data가 선택되지 않았습니다. !!</h5><p></p><br>",mainFocus,"","");			
					return null;
				}
			}
			
			if (modal_OpenFlag) {
				// 모달을 드레그할 수 있도록 처리
			    // Make the DIV element draggable:	    
			    
				var element = document.querySelector('#' + modalName.id);
			    dragElement(element);
	            //수정시 키는 readonly
	            modal_key_hidden(flag) ;
	            
			    function dragElement(elmnt) {
			        var pos1 = 0, pos2 = 0, pos3 = 0, pos4 = 0;
			        // 어디든 클릭하여 움직여도 가능 (.modal-content)
			        // 타이틀 클릭하여 움직여만 가능 (.modal-header)
			        // 필요시 변경하여 사용하면 됨
			        if (elmnt.querySelector('.modal-header')) {
			            elmnt.querySelector('.modal-header').onmousedown = dragMouseDown;
			        } else {
			            elmnt.onmousedown = dragMouseDown;
			        }
			        function dragMouseDown(e) {
			            e = e || window.event;
			            //e.preventDefault(); // 기본 동작 방지
			            pos3 = e.clientX;
			            pos4 = e.clientY;
			            document.onmouseup = closeDragElement;
			            document.onmousemove = elementDrag;
			        }
		
			        function elementDrag(e) {
			            e = e || window.event;
			            //e.preventDefault(); // 기본 동작 방지
			            pos1 = pos3 - e.clientX;
			            pos2 = pos4 - e.clientY;
			            pos3 = e.clientX;
			            pos4 = e.clientY;
			            elmnt.style.top  = (elmnt.offsetTop - pos2)  + "px";
			            elmnt.style.left = (elmnt.offsetLeft - pos1) + "px";
			        }
		
			        function closeDragElement() {
			            document.onmouseup = null;
			            document.onmousemove = null;
			        }
			    }
		
			    function centerModal() {
			        const modal = document.querySelector('#' + modalName.id);
			        modal.style.top  = "50%";
			        modal.style.left = "50%";
			        modal.style.transform = "translate(-50%, -50%)";
			    }
			    // 모달 띄울 때 항상 중앙에 위치
			    $("#" + modalName.id).on('show.bs.modal', function () {	    	
			        centerModal();
			        var firstFocus = $(this).find('input:first');
			        setTimeout(function () {
		     	        $("#" + firstFocus.attr('id')).focus();
			        }, 500); // 포커스 강제 설정
			    });
			    // 모달 창 크기가 변경될 때도 중앙에 유지
			    window.addEventListener('resize', centerModal);
			    // 모달 띄우기
			    $("#" + modalName.id).modal('show');   
			    
			    if (getCookie("s_userid")) {
			        inputZone.querySelector("[name='regUser']").value = getCookie("s_userid");
			        inputZone.querySelector("[name='updUser']").value = getCookie("s_userid");
			    }

			    if (getCookie("s_connip")) {
			        inputZone.querySelector("[name='regIp']").value = getCookie("s_connip");
			        inputZone.querySelector("[name='updIp']").value = getCookie("s_connip");
			    }  
			}
		}
		function fn_Potion() {
		    
			const modal = document.querySelector('#' + modalName.id);
		    modal.style.top  = "50%";
		    modal.style.left = "50%";
		    modal.style.transform = "translate(-50%, -50%)";    
		}
		</script>
		<!-- ============================================================== -->
		<!-- modal Form 띄우기 End -->
		<!-- ============================================================== -->
		
		<!-- ============================================================== -->
		<!-- DataTable 설정 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		function fn_FirstGridSet() {
			(function($) {
				 dataTable = $('#' + tableName.id).DataTable({	
						language : {
							search: "자 료 검 색 : ",
						    emptyTable: "데이터가 없습니다.",
						    lengthMenu: "_MENU_",
						    info: "현재 _START_ - _END_ / 총 _TOTAL_건",
						    infoEmpty: "데이터 없음",
						    infoFiltered: "( _MAX_건의 데이터에서 필터링됨 )",
						    loadingRecords: "대기중...",
						    processing: "잠시만 기다려 주세요...",
						    paginate: {"next": "다음", "previous": "이전"},
						},
						scrollX:        btm_Scroll,
						autoWidth:      auto_Width,				
					    scrollY:        page_Hight, 
					    scrollCollapse: p_Collapse,
					    select:         row_Select,					    
					    processing:     datWaiting,
					    paging:         page_Navig,
					    ordering:       hd_Sorting,					    
					    info:           info_Count,					    
		    			searching:      searchShow,
		    			search: {
		    	            return:     find_Enter,          	            
		    	        },		    	        
					    rowCallback: function(row, data, index) {
				            $(row).find('td').css('padding',colPadding); 
				        },				        
				        lengthMenu: [data_Count, data_Count],
				        pageLength: defaultCnt, 
				        // 페이지와 버튼 넓히기  
						//dom: showButton   ? '<"row"<"col-sm-2"l><"col-sm-2"B><"col-sm-5"><"col-sm-3"f>>t<"row mt-2"<"col-sm-7"i><"col-sm-5"p>>'
						//                  : '<"row"<"col-sm-2"l><"col-sm-7"><"col-sm-3"f>>t<"row mt-2"<"col-sm-7"i><"col-sm-5"p>>',
							// 페이지와 버튼 간격 좁히기 
						dom: showButton  
						        ? '<"datatable-controls d-flex align-items-center justify-content-between"<"d-flex"<"mr-2"l><"mr-2"B><"ml-auto"f>>>' +
						          't' +
						          '<"row mt-2"<"col-sm-7"i><"col-sm-5"p>>'
						        : '<"datatable-controls d-flex align-items-center justify-content-between"<"d-flex"<"mr-2"l><"ml-auto"f>>>' +
						          't' +
						          '<"row mt-2"<"col-sm-7"i><"col-sm-5"p>>',
	                        //
						                  
				             buttons: showButton
				             ? [
				            	{
				        		    extend: 'copy',
				        		    text:  copyBtn_nm,
				        		    title: copy_Title
				        		},
				        		{
				        			extend: 'excelHtml5',
				        		    text: excelBtnnm,
				        		    filename: function() {
				        		        var d = new Date();
				        		        var formattedDate = d.getFullYear() + 
				        		                            ('0' + (d.getMonth() + 1)).slice(-2) + 
				        		                            ('0' + d.getDate()).slice(-2) + '_' +
				        		                            ('0' + d.getHours()).slice(-2) + 
				        		                            ('0' + d.getMinutes()).slice(-2) + 
				        		                            ('0' + d.getSeconds()).slice(-2);
				        		        return excelFName + formattedDate;
				        		    },
				        		    title: excelTitle
				        		},  
				        		{
				        			extend: 'print',
				        			text: printBtnnm,
				        		    autoPrint: true,
				        		    title: printTitle,
				        		    customize: function(win) {
				        		        $(win.document.body).find('h1').text(printTitle);
				        		        $(win.document.body).css('font-size', '10pt');
				        		        $(win.document.body).find('table')
				        		            .addClass('compact')
				        		            .css('font-size', 'inherit');
				        		    }
				        		}]
				             : []
				        ,
			    		columns: gridColums,
				        order: muiltSorts,
					    columnDefs: [
					    	// 특정 열만 정렬
					    	{ 
					    		orderable: true,  
					    		targets: showSortNo 
					    	},					    	
					    	// 모든 나머지 열 정렬 불가능 설정
				            {
				                orderable: false,
				                targets: '_all'
				            },				            
				         	// column 숨김
				            { 
				            	visible: false, 
				            	targets: hideColums 
				            },
					        {
				            	targets: markColums,
					            render: function(data, type, row) {
					                return type === 'display' && data.length > txt_Markln ?
					                data.substr(0, txt_Markln) + '...' : data;
					            }
					        },				            
					        {
					            targets: ['_all'], 
					            createdCell: function (td, cellData, rowData, row, col) {
					                $(td).css('cursor', mousePoint);
					            }
					        }
					    ],
				        ajax: dataLoad,
					});
				 
				// 전체 선택 체크박스 기능
			    $('#selectAll').on('click', function() {
			        var rows = dataTable.rows({ 'search': 'applied' }).nodes();
			        $('input[type="checkbox"]', rows).prop('checked', this.checked);
			    });
		
				
			    // 개별 체크박스 변경 시 전체 선택 체크박스 상태 업데이트
			    $('#' + tableName.id + ' tbody').on('change', 'input[type="checkbox"]', function() {
			        var allChecked = ($('input[type="checkbox"]:checked', dataTable.rows().nodes()).length === dataTable.rows().count());
			        $('#selectAll').prop('checked', allChecked);
			    });
			    
			    
			    // 입력 버튼 클릭 이벤트
			    $('#' + tableName.id + ' tbody').on('click', '.ins-btn', function() {
			        // 여기에 입력 로직을 구현하세요
			        
			    });
			    // 수정 버튼 클릭 이벤트
			    $('#' + tableName.id + ' tbody').on('click', '.upt-btn', function() {
			        var data = dataTable.row($(this).parents('tr')).data();
			        // 여기에 수정 로직을 구현하세요
			    });
		
			    // 삭제 버튼 클릭 이벤트
			    $('#' + tableName.id + ' tbody').on('click', '.del-btn', function() {
			    	
			    	var data = dataTable.row($(this).parents('tr')).data();
			    	
			    	messageBox("9","<h5>정말로 삭제하시겠습니까 ? 수가코드 : " + data.fee_code + " 입니다. </h5><p></p><br>",mainFocus,"","");
			    	confirmYes.addEventListener('click', () => {
			    		// Yes후 여기서 처리할 로직 구현
			    		
			    		// grid data 삭제
			    		dataTable.row($(this).parents('tr')).remove().draw();    		 
			    		messageDialog.hide();
			    		
			        });
			    });
				
			    // 컬럼 Click과 CheckBox를 이벤트 동작이 동시에 일어나 분리함  
			    dataTable.on('click', 'td', function(e) {
			    	var column = $(this).index();        
			        var $row = $(this).closest('tr');
			        var $checkbox = $row.find('input[type="checkbox"]');
			        
			        // 체크박스가 아닌 다른 부분을 클릭했을 때 방지하기 위해 column순번 넣음
			        if ((!$(e.target).is(':checkbox')) & column === 0) {
			            e.preventDefault();         // 기본 동작 방지
			            $checkbox.trigger('click'); // 체크박스 클릭 이벤트 트리거
			        }
			    });
			    // 체크박스 클릭 이벤트
			    dataTable.on('change', 'input[type="checkbox"]', function(e) {
			        e.stopPropagation(); // 이벤트 전파 중지
			        var $row = $(this).closest('tr');
			    });
			    
			    /* row data선택 후 value set start */
			    dataTable.on('click', 'tbody tr', function() {
				    edit_Data = dataTable.row(this).data();
				});	    
			    /* 싱글 선택 start */
			    if (row_Select) {
				    dataTable.on('click', 'tbody tr', (e) => {
				  	    let classList = e.currentTarget.classList;
				  	 
				  	    if (!classList.contains('selected')) {
				  	    	dataTable.rows('.selected').nodes().each((row) => row.classList.remove('selected'));
				  	        classList.add('selected');
				  	    } 
				  	});    
			    }
				//더블클릭시 수정모드  
			    $('#' + tableName.id + ' tbody').on('dblclick', 'tr', function () {
			        let table = $('#' + tableName.id).DataTable();
			        let rowData = table.row(this).data(); // 해당 행 데이터 가져오기
			        modal_Open('U', rowData);
			    });
				//datatable(jquery) 옵션관련 label을 span 변환 
				 $(document).ready(function() {
	                 let replaceLabelWithSpan = function(forValue) {
	                     let $label = $("label[for='" + forValue + "']");
	                     if ($label.length) {
	                         let $span = $("<span>").html($label.html()).attr("id", $label.attr("for"));
	                         $label.replaceWith($span);
	                     }
	                 };

	                 replaceLabelWithSpan('dt-search-0');
	                 replaceLabelWithSpan('dt-length-0');
	                 replaceLabelWithSpan('dt-length-1');
	             });
			    
			})(jQuery);
			
		}	   
		
		//ajax 함수 정의
		function dataLoad(data, callback, settings) {
		
			// var table = $(settings.nTable).DataTable();
		    // table.processing(true); // 처리 중 상태 시작
				
		    let find = {};
		   	
		   	for (let findValue of findValues) {
		   		let key = findValue.id === "feeType1" ? "feeType" : findValue.id;
		   		find[key] = findValue.val;
		   	}
		   	
		    $.ajax({
		        type: "POST",
		        url: "/base/diseCdList.do",
		        data: find,
		        dataType: "json",
		        
		        // timeout: 10000, // 10초 후 타임아웃
		        beforeSend : function () {
		        	
				},
		        success: function(response) {
		        	// table.processing(false); // 처리 중 상태 종료
		            if (response && Object.keys(response).length > 0) {
		            	callback(response);
		            } else {
		            	callback([]); // 빈 배열을 콜백으로 전달
		            }
		        },
		        error: function(jqXHR, textStatus, errorThrown) {
		        	// table.processing(false); // 처리 중 상태 종료		                    
		            callback({
		                data: []
		            });
		            // table.clear().draw(); // 테이블 초기화 및 다시 그리기
		        }
		    });
		    
		    
		}
		
		
		// DataTable에 자료 담기 Start	   
		function fn_FindData() {
			
			// 조회조건이 있을 경우	
			if (findValues && findValues.length > 0) {
				
				// 조회조건시 문자 길이가 있을 경우
				if (findTxtln > 0) {
						
					const foundItem = findValues.find(item => item.chk === true);
		
					if (foundItem !== undefined) {
						
						const index = findValues.findIndex(item => item.id === foundItem.id);
						
					    let { kCount, eCount, nCount, tCount } = getLengthCounts(findValues[index].val);
						
					    if (tCount >= findTxtln) {
			                fn_FindDataTable(); 	
						} else {
							messageBox("4","조회시 " + findTxtln + "글자 이상 " + getCodeMessage("A001"),findValues[index].id,"","");
						}
					    
					} else {
					    
					    messageBox("4","글자수 " + findTxtln + "글자 이상 조건이 있지만 조회 객체에는 true설정 안됨 !!","","","");			    
					}
					
				} else {
					fn_FindDataTable();
				}
			} else {
				fn_FindDataTable();
			}
			
		}
		
		function fn_FindDataTable() {
			if (firstflag) {
				firstflag = false;
				tableName.style.display = 'inline-block';
				fn_FirstGridSet();	
			} else {
				dataTable.ajax.reload();
			}
			edit_Data = null;
			// 재조회시 전체 선택 체크박스 해제
			$("#selectAll").prop("checked", false);
		}
		
		function fn_re_load(){
			if (findValues && findValues.length > 0) {
				fn_FindData();
			} 
		}
		//DataTable에 자료 담기 End
		</script>
		<!-- ============================================================== -->
		<!-- DataTable 설정 End -->
		<!-- ============================================================== -->
		
		<!-- ============================================================== -->
		<!-- 입력, 수정, 삭제 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		//Modal Form에서 입력
		//일력값 오류체크및 서버데이타전달(json) 
		function validateForm() {
		    const results = formValCheck(inputZone.id, {
		    	diagCode:     { kname: "수가코드", k_min: 3, k_max: 10, k_req: true, k_spc: true, k_clr: true },
		        startDt:      { kname: "시작일자", k_req: true },
		        endDt:        { kname: "종료일자", k_req: true },
		        vcode:        { kname: "특정코드" },
		        minAge:       { kname: "상한연령", k_req: true },
		        maxAge:       { kname: "하한연령", k_req: true },
		        korDiagName:  { kname: "한글명", k_req: true },
		        engDiagName:  { kname: "영문명", k_req: true },
		        genderTType:  { kname: "남녀구분"},
		        infectType:   { kname: "법정전염병"},
		        icd10Code:    { kname: "ICD10"},
		        diagType:     { kname: "상병구분",k_req: true}
		    });
		    return results;
		}
		//그리드상 데이타생성및 수정 작업
		function newuptData() {
        	let newData = {
        	    diagCode:     $('#diagCode').val(),
                startDt:      replaceMulti($('#startDt').val(), "-", "/"),
                endDt:        replaceMulti($('#endDt').val(), "-", "/"), 
                vcode:         $('#vcode').val(),
                minAge:       $('#minAge').val(),
                maxAge:       $('#maxAge').val(),
                korDiagName: $('#korDiagName').val(),
                engDiagName: $('#engDiagName').val(),
                genderType:   $('#genderType').val(),
                infectType:   $('#infectType').val(),
                icd10Code:    $('#icd10Code').val(),
                diagType:     $('#diagType').val(),
			    };
		    return newData;
		}	
		function fn_Insert(){
			const results = validateForm();
			if (results)
			{
				let dats = [];
				let data = {};
		        results.forEach(result => {
		        	if (format_convert.length > 0) {
		        		if (format_convert.includes(result.id)) {
				            data[result.id] = replaceMulti(result.val,'-','/');		        		
			        	}else{
			        		data[result.id] = result.val;
			        	}
		        	}else{
		        		data[result.id] = result.val;
		        	}	
		        });
				
		        dats.push(data);	    
			    $.ajax({
			            type: "POST",
			            url: "/base/diseCdInsert.do",
			            data: JSON.stringify(dats),
			            contentType: "application/json",
			    	    dataType: "json",
			            success: function(response) {
			            	// checkbox, 자동순번은 넣지 않습니다.
			            	// *******단, 나머지 컬럼은 반드시 기술해야 합니다. 
			            	let newData = newuptData();
	
			            	dataTable.row.add(newData).draw(false);
			            	
			            	messageBox("1","<h5> 정상처리 되었습니다 ...... </h5><p></p><br>",mainFocus,"","");	            	
			            	$("#" + modalName.id).modal('hide');
			            	
			        	},
			        	error: function(xhr, status, error) {
				         	switch (xhr.status){  
				         	     case 500: messageBox("5","<h5>서버에 문제가 발생했습니다.</h5>" +  
			                               "<h6>잠시후 다시, 시도해주십시요. !!</h6>",mainFocus,"","");
				        		    break;
				         	     case 400:
				        		    messageBox("5","<h5>기존자료가 존재합니다.</h5>" +  
			                               "<h6>다시 확인하고, 시도해주십시요. !!</h6>",mainFocus,"","");
				        		    break;
				        		 defalut:  
				                     messageBox("5", "<h5>알 수 없는 오류가 발생했습니다.</h5>" +  
			                                   "<h6>관리자에게 문의하세요.</h6>", mainFocus, "", "");
			                        break;
				        		end    
				           	}
			        	}	
			    });
			}
		}
		// Modal Form에서 수정
		function fn_Update() {
		    // 1. 입력값 검증 및 유효성 검사
            const results = validateForm();
		    if (results) {
		        // 2. 데이터 수집
		        let data = {};
		        results.forEach(result => {
		        	if (format_convert.length > 0) {
		        		if (format_convert.includes(result.id)) {
				            data[result.id] = replaceMulti(result.val,'-','/');		        		
			        	}else{
			        		data[result.id] = result.val;
			        	}
		        	}else{
		        		data[result.id] = result.val;
		        	}	
  	
		        });
		
		        // 3. 선택된 행의 Primary Key 가져오기
		        var selectedRows = dataTable.rows('.selected');
		        let keys = dataTableKeys(dataTable, selectedRows);
		
		        // 4. Primary Key와 입력 데이터 병합 (배열로 만들어 서버에 전송)
		        let mergeData = keys.map(key => ({ ...data, ...key }));
		        // 5. AJAX로 서버 업데이트 요청
		        $.ajax({
		            type: "POST",
		            url: "/base/diseCdUpdate.do",
		            data: JSON.stringify(mergeData), // JSON 변환
		            contentType: "application/json",
		            dataType: "json",
		            success: function(response) {
		                console.log("업데이트 성공", response);
		                // 6. DataTable에 변경된 값 반영
		                let updatedData = newuptData();		                

		                selectedRows.every(function(rowIdx) {
		                    let rowData = this.data();
		                    Object.keys(updatedData).forEach(function(key) {
		                    	rowData[key] = updatedData[key];
		                    });
		                    this.data(rowData);
		                });
		
		                dataTable.draw(false);
		                
		                // 7. 모달 닫기 및 성공 메시지 표시
		                $("#" + modalName.id).modal('hide');
		                messageBox("1", "<h5> 정상적으로 업데이트되었습니다. </h5>", mainFocus, "", "");
		            },
		            error: function(xhr, status, error) {
		                console.error("업데이트 실패", xhr.responseText);
		                messageBox("5", "<h5>서버에 문제가 발생했습니다.</h5><h6>잠시 후 다시 시도해주세요.</h6>", mainFocus, "", "");
		            }
		        });
		    }
		}

		// Modal Form에서 삭제
		function fn_Delete(){
			let isKey = false;
			// success:  성공 또는 완료를 나타내는 녹색 체크 마크 아이콘
			// error:    오류나 실패를 나타내는 빨간색 X 아이콘
			// warning:  주의나 경고를 나타내는 노란색 느낌표 아이콘
			// info:     정보를 나타내는 파란색 i 아이콘
			// question: 질문이나 확인을 나타내는 파란색 물음표 아이콘	
			Swal.fire({title:'삭제여부',text:'정말 삭제 하시겠습니까 ?', icon:'question' ,
					   showCancelButton:true,confirmButtonText:'예',cancelButtonText:'아니오',
					   customClass: {
						   popup: 'small-swal'}
			     }).then((result) => {
				// 사용자가 '예' 버튼을 클릭한 경우
				let data = {};
				if (result.isConfirmed) {
					// (수정.삭제 primaryKey로 조회)			
				    // primaryKey로 설정된 컬럼 찾기 
				    var selectedRows = dataTable.rows('.selected');
					let keys = dataTableKeys(dataTable, selectedRows);
					if (keys.length > 0) {	        	
						$.ajax({
				            type: "POST",
				            url: "/base/diseCdDelete.do",	    	    
				    	    data: JSON.stringify(keys),	    	    
				    	    contentType: "application/json",
				    	    dataType: "json",
				            success: function(response) {
				            	Swal.fire({
						            title: '처리확인',
						            text:  '정상처리 되었습니다. ',
						            icon:  'success',
						            confirmButtonText: '확인',
						            timer: 1500, // 1.5초후 없어짐
						            timerProgressBar: true,
						            showConfirmButton: false,
						            customClass: {
										   popup: 'small-swal'}
						        });
							    // 선택된 행 삭제
							    selectedRows.remove().draw();
							    // 삭제 후 선택 초기화
							    selectedRow = null; 
							    $("#" + modalName.id).modal('hide');
		
				        	},
				        	error: function(xhr, status, error) {
				        		Swal.fire({
						            title: '에러확인',
						            text:  '문제 발생, 잠시후 다시 하십시요.',
						            icon:  'error',
						            confirmButtonText: '확인',
						            timer: 1500, // 1.5초후 없어짐
						            timerProgressBar: true,
						            showConfirmButton: false,
						            customClass: {
										   popup: 'small-swal'}
						        });
				        	}
					    });
							
					} else {
						Swal.fire({
				            title: '오류확인',
				            text:  '삭제 Key가 존재하지 않습니다. ',
				            icon:  'warning',
				            confirmButtonText: '확인',
				            timer: 1500, // 1.5초후 없어짐
				            timerProgressBar: true,
				            showConfirmButton: false ,
				            customClass: {
								   popup: 'small-swal'}
				        });
					}
				
				} else if (result.isDismissed) {
					Swal.fire({
			            title: '취소확인',
			            text:  '작업이 취소 되었습니다. ',
			            icon:  'info',
			            confirmButtonText: '확인',
			            timer: 1000, // 1.5초후 없어짐
			            timerProgressBar: true,
			            showConfirmButton: false ,
			            customClass: {
							   popup: 'small-swal'}
			        });
				}
			});
		}
		// Check된 자료 찾아 삭제
		function fn_findchk(){
			let isKey = false; 	    
		 	// success:  성공 또는 완료를 나타내는 녹색 체크 마크 아이콘
			// error:    오류나 실패를 나타내는 빨간색 X 아이콘
			// warning:  주의나 경고를 나타내는 노란색 느낌표 아이콘
			// info:     정보를 나타내는 파란색 i 아이콘
			// question: 질문이나 확인을 나타내는 파란색 물음표 아이콘	
			Swal.fire({title:'삭제여부',text:'정말 삭제 하시겠습니까 ?', 
				       icon:'question' ,
					   showCancelButton:true,confirmButtonText:'예',cancelButtonText:'아니오',
					   customClass: {
						   popup: 'small-swal'}
			          }).then((result) => {

               	  // 사용자가 '예' 버튼을 클릭한 경우
				if (result.isConfirmed) {
					// 체크박스가 ':checked'인 행만 선택
					let selectedRows = dataTable.rows(function (idx, data, node) {
					    let $row = $(node); // 현재 행의 DOM 노드
					    let $checkbox = $row.find('input[type="checkbox"]'); // 체크박스 찾기
					    return $checkbox.is(':checked'); // 체크된 행만 필터링
					});
					
					let keys = dataTableKeys(dataTable, selectedRows);
					
			        if (keys.length > 0) {
						$.ajax({
				            type: "POST",
				            url: "/user/diseCdDelete.do",	    	    
				    	    data: JSON.stringify(keys),	    	    
				    	    contentType: "application/json",
				    	    dataType: "json",
				            success: function(response) {
				            	Swal.fire({
						            title: '처리확인',
						            text:  '정상처리 되었습니다. ',
						            icon:  'success',
						            confirmButtonText: '확인',
						            timer: 1500, // 1.5초후 없어짐
						            timerProgressBar: true,
						            showConfirmButton: false ,
						            customClass: {
										   popup: 'small-swal'}
						        });
				            	// 선택된 행 삭제
							    selectedRows.remove().draw();
							    // 삭제 후 선택 초기화
							    selectedRow = null; 
				        	},
				        	error: function(xhr, status, error) {
				        		Swal.fire({
						            title: '에러확인',
						            text:  '문제 발생, 잠시후 다시 하십시요.',
						            icon:  'error',
						            confirmButtonText: '확인',
						            timer: 1500, // 1.5초후 없어짐
						            timerProgressBar: true,
						            showConfirmButton: false ,
						            customClass: {
										   popup: 'small-swal'}
						        });
				        	}
					    });
							
					} else {
						
						Swal.fire({
				            title: '오류확인',
				            text:  '삭제 Key가 존재하지 않습니다. ',
				            icon:  'warning',
				            confirmButtonText: '확인',
				            timer: 1500, // 1.5초후 없어짐
				            timerProgressBar: true,
				            showConfirmButton: false ,
				            customClass: {
								   popup: 'small-swal'}
				        });
					}
			        
			          
				
				
				} else if (result.isDismissed) {
					Swal.fire({
			            title: '취소확인',
			            text:  '작업이 취소 되었습니다. ',
			            icon:  'info',
			            confirmButtonText: '확인',
			            timer: 1500, // 1.5초후 없어짐
			            timerProgressBar: true,
			            showConfirmButton: false ,
			            customClass: {
							   popup: 'small-swal'}
			        });
				}
			});
		}
		</script>	
		<!-- ============================================================== -->
		<!-- 입력, 수정, 삭제 End -->
		<!-- ============================================================== -->
			
		<!-- ============================================================== -->
		<!-- 기타 정보 Start -->
		<!-- ============================================================== -->
		<script type="text/javascript">
		// key Setting
		function dataTableKeys(dataTable, selectedRows) {
			// 데이터 객체 초기화
			let  keysID = []; 
			if (selectedRows.count() > 0) {
			    // 선택된 행의 데이터 가져오기
			    selectedRows.every(function(rowIdx, tableLoop, rowLoop) {
			        var rowData = this.data(); // 현재 행의 데이터 가져오기
			        let  key_ID = {};
			        // rowData가 배열이 아니라 객체 형태일 경우
			        if (rowData && typeof rowData === "object") {
			        	// primaryKey로 설정된 컬럼 찾기
				        dataTable.settings()[0].aoColumns.forEach(function(column, index) {
				            if (column.primaryKey) {
				            	// primaryKey로 name으로 id 설정
				            	key_ID[column.name] = rowData[column.data]; 
				            }	
				        });
		
				        // 객체를 배열에 추가
				        keysID.push(key_ID);
			        } 
			    });
			}
			return keysID;
		}
		
		// 첫조회 확인
		function find_Check() {
			if (!firstflag){
				
				if (findTxtln > 0) {
					
					const foundItem = findValues.find(item => item.chk === true);
		
					if (foundItem !== undefined) {
						
						const index = findValues.findIndex(item => item.id === foundItem.id);
						
					    let { kCount, eCount, nCount, tCount } = getLengthCounts(findValues[index].val);
						
					    if (tCount >= findTxtln) {
					    	tableName.style.display = 'inline-block';
							fn_FirstGridSet();	
						} else {
							firstflag = true;
							messageBox("4","조회시 " + findTxtln + "글자 이상 " + getCodeMessage("A001"),findValues[index].id,"","");
						}
					    
					} else {
						firstflag = true;
					    messageBox("4","글자수 " + findTxtln + "글자 이상 조건이 있지만 조회 객체에는 true설정 안됨 !!",mainFocus,"","");			    
					}
					
				} else {
					tableName.style.display = 'inline-block';
					fn_FirstGridSet();
				}
		    }	
			$("#" + mainFocus).focus();
		}
		// 공통담기
		function comm_Check() {			
			if (list_code.length > 0) {
				$.ajax({
				    type: "POST",
				    url: "/base/commList.do",    
				    data: {
				        listGb: list_flag,
				        listCd: list_code
				    },
				    dataType: "json",
				 	
				    beforeSend : function () {
				    	
					},
				    success: function(response) {
				   	
				        const commList = response.data || [];
				        
				        for (var i = 0; i < select_id.length; i++) {
				            
				        	let select = $('#' + select_id[i]);
				            select.empty();
				            
				            let filteredItems = commList.filter(item => item.codeCd === list_code[i]);
				            
				            if (filteredItems.length > 0) {
				            	if (firstnull[i] === "Y")
				            		select.append('<option value="">선택</option>');
				            		
				            	filteredItems.forEach(function (item) {
				                    select.append('<option value=' + item.subCode + '>' + item.subCodeNm + '</option>');
				                });
				            } else {
				                select.append('<option value="">No options</option>');
				            }
				        }
				    },
				    error: function(jqXHR, textStatus, errorThrown) {
				    	console.error("Status:   " + jqXHR.status);
				        console.error("Response: " + jqXHR.responseText);
				    }
				});
			}
		}
			
		
		//mask 설정
		$(function(e) {
		    "use strict";
		    $(".date1-inputmask").inputmask("9999-99-99"),
		    $(".phone-inputmask").inputmask("(999)-9999-9999"),
		    $(".email-inputmask").inputmask({
		        mask: "*{1,20}[.*{1,20}][.*{1,20}][.*{1,20}]@*{1,20}[*{2,6}][*{1,2}].*{1,}[.*{2,6}][.*{1,2}]",
		        greedy: !1,
		        onBeforePaste: function(n, a) {
		            return (e = e.toLowerCase()).replace("mailto:", "")
		        },
		        definitions: {
		            "*": {
		                validator: "[0-9A-Za-z!#$%&'*+/=?^_`{|}~/-]",
		                cardinality: 1,
		                casing: "lower"
		            }
		        }
		    })
		});
		
		// modal EnterKey 
		document.addEventListener('DOMContentLoaded', () => {
			inputEnterFocus(inputZone.id);
		});
		
		
		// Table Heads 정리하기
        if (c_Head_Set.length > 0) {
        	
        	const thead = document.createElement('thead');
       	    thead.id = 'tableHead';

       	    const tr = document.createElement('tr');

       	    // 체크박스 열 추가
       	    if (s_CheckBox) {
       	        const th = document.createElement('th');
       	        th.innerHTML = '<input type="checkbox" id="selectAll">';
       	        tr.appendChild(th);
       	    }

       	    // 자동 번호 열 추가
       	    if (s_AutoNums) {
       	        const th = document.createElement('th');
       	        th.textContent = 'No';
       	        tr.appendChild(th);
       	    }

       	    // 헤더 배열을 순회하며 <th> 추가
       	    c_Head_Set.forEach(header => {
       	        const th = document.createElement('th');
       	        th.textContent = header; // 텍스트만 추가
       	        tr.appendChild(th);
       	    });

	       	thead.appendChild(tr);
	       	    
       	    // 기존 thead가 있으면 대체하고 없으면 새로 추가
       	    const existingThead = tableName.querySelector('thead');
       	    if (existingThead) {
       	    	tableName.removeChild(existingThead);
       	    }
       	    tableName.insertBefore(thead, tableName.firstChild);
        }
		// Table Columns 정리하기
        if (columnsSet.length > 0) {
        	gridColums = [];
        	let setnum = 0;
        	if (s_CheckBox) {
	   			gridColums.push({ data: null, orderable: false, searchable: false, className: 'select-checkbox dt-body-center',
	               	render: function (data, type, full, meta) {
	                   	return '<input type="checkbox" name="id[]" value="' + $('<div/>').text(data.id).html() + '">';
	               	}
	           	});
	   			setnum++;
       	 	}
        	if (s_AutoNums) {
        		gridColums.push({ data: null, orderable: false, searchable: false, className: 'dt-body-center',
                    render: function (data, type, row, meta) {
                        return meta.row + 1; // 자동순번: 현재 행 번호
                    }
                });
        		setnum++;
            }
        	let mark_Colnm = []; 
        	let show_Sorts = [];
        	let hide_Colnm = [];
        	let muilt_Sort = [];
        	for (let i = 0; i < columnsSet.length; i++) {
        		gridColums.push(columnsSet[i]);
        		for (let a = 0; a < markColums.length; a++) {
        			if (markColums[a] === columnsSet[i].data) {
        				mark_Colnm.push(setnum+i);
        			}
        		}
        		for (let b = 0; b < showSortNo.length; b++) {
        			if (showSortNo[b] === columnsSet[i].data) {
        				show_Sorts.push(setnum+i);
        			}
        		}
        		for (let c = 0; c < hideColums.length; c++) {
        			if (hideColums[c] === columnsSet[i].data) {
        				hide_Colnm.push(setnum+i);
        			}
        		}
        		for (let d = 0; d < muiltSorts.length; d++) {
        			if (muiltSorts[d][0] === columnsSet[i].data) {
        				muilt_Sort.push(setnum+i); 
        				muilt_Sort.push(muiltSorts[d][1]);
        			}
        		}
        	}
        	if (mark_Colnm.length > 0) { markColums = mark_Colnm; }
        	if (show_Sorts.length > 0) { showSortNo = show_Sorts; }
        	if (hide_Colnm.length > 0) { hideColums = hide_Colnm; }
        	if (muilt_Sort.length > 0) {        		
        		muiltSorts = [];
	        	for (let j = 0; j < muilt_Sort.length; j += 2) {
	        		muiltSorts.push([muilt_Sort[j],muilt_Sort[j + 1]]);
	        	}
        	}
        }
		// 조회 조건 담기
		function findField(element) {
			
			const index = findValues.findIndex(item => item.id === element.id);
		
			if (index !== -1) {
			    findValues[index].val = element.value;
			} else {
			    findValues.push({ id: element.id, val: element.value });
			}
		}
		// 조회 조건에서 input Field가 있으면 EnterKey 후 검색 (단, input Field에서 함수 호출 해야됨)
		function findEnterKey() {
		    if (event.key === 'Enter') {
		    	fn_FindData(); 
		    }
		}
		function modalMainClose() {
			$("#" + modalName.id).modal('hide');
		}
		//권한조건체크 applyAuthControl.js
	    document.addEventListener("DOMContentLoaded", function() {
	        applyAuthControl();
	    });
		</script>
		<!-- ============================================================== -->
		<!-- 기타 정보 End -->
		<!-- ============================================================== -->

		<!-- ============================================================== -->
		<!-- 엑셀 업로드 Start -->
		<!-- ============================================================== -->
		<script src="/asset/js/excel-read.js?v=20261214d"></script>
		<script type="text/javascript">
		console.log('[엑셀모듈-DISE] 스크립트 블록 로드됨');
		// 엑셀 업로드 관련 변수
		var excelParsedData = [];
		var excelHeaders = [];
		var excelPreviewDT = null;
		var excelColumnMap = {};
		var excelCachedFile = null;
		var excelSheetInfo = null;       // 여러 시트를 합쳐 불러왔을 때 시트별 건수(안내 줄용)
		var excelHasMultiSheet = false;
		var excelModalClosable = false;
		var excelCheckedSet = new Set();

		// 엑셀 날짜 → yyyy/mm/dd 변환
		function excelDateToStr(val) {
			if (!val && val !== 0) return '';
			if (val instanceof Date && !isNaN(val.getTime())) {
				var dy = val.getFullYear();
				var dm = ('0' + (val.getMonth() + 1)).slice(-2);
				var dd0 = ('0' + val.getDate()).slice(-2);
				return dy + '/' + dm + '/' + dd0;
			}
			var s = String(val).trim();
			if (!s) return '';
			function toFullYear(yy) { var n = parseInt(yy, 10); return (n <= 49 ? 2000 + n : 1900 + n); }
			if (/^\d{5,}$/.test(s) || /^\d+\.\d+$/.test(s)) {
				var num = parseFloat(s);
				if (num > 1 && num < 200000) {
					var utcDays = Math.floor(num - 25569);
					var utcValue = utcDays * 86400 * 1000;
					var d = new Date(utcValue);
					var y = d.getUTCFullYear();
					var m = ('0' + (d.getUTCMonth() + 1)).slice(-2);
					var dd = ('0' + d.getUTCDate()).slice(-2);
					return y + '/' + m + '/' + dd;
				}
			}
			var m1 = s.match(/^(\d{4})[\-\/\.](\d{1,2})[\-\/\.](\d{1,2})/);
			if (m1) return m1[1] + '/' + ('0' + m1[2]).slice(-2) + '/' + ('0' + m1[3]).slice(-2);
			var m2 = s.match(/^(\d{4})(\d{2})(\d{2})$/);
			if (m2) return m2[1] + '/' + m2[2] + '/' + m2[3];
			var m3 = s.match(/^(\d{1,2})[\-\/\.](\d{1,2})[\-\/\.](\d{4})$/);
			if (m3) return m3[3] + '/' + ('0' + m3[1]).slice(-2) + '/' + ('0' + m3[2]).slice(-2);
			var m4 = s.match(/^(\d{1,2})[\-\/\.](\d{1,2})[\-\/\.](\d{2})$/);
			if (m4) { var fY = toFullYear(m4[3]); return fY + '/' + ('0' + m4[1]).slice(-2) + '/' + ('0' + m4[2]).slice(-2); }
			return s;
		}

		// 일자 구분자 제거
		function stripDateSep(s) {
			if (!s) return '';
			return String(s).replace(/[\-\/\.]/g, '');
		}

		function toStr(val) { if (!val && val !== 0) return ''; return String(val).trim(); }
		function toIntStr(val) {
			if (!val && val !== 0) return '0';
			var s = String(val).trim().replace(/,/g, '');
			if (isNaN(s)) return '0';
			return s;
		}

		// 행 전체를 DB 포맷으로 변환
		function convertRowToDbFormat(row) {
			// 적용일자 기본값 (상병 엑셀에 적용일자가 없으면 '20000101' 사용)
			var sDt = stripDateSep(excelDateToStr(row.startDt));
			if (!sDt) sDt = '20000101';
			return {
				diagCode:    toStr(row.diagCode),
				startDt:     sDt,
				endDt:       row.endDt ? stripDateSep(excelDateToStr(row.endDt)) : '20991231',
				korDiagName: toStr(row.korDiagName),
				engDiagName: toStr(row.engDiagName),
				genderType:  toStr(row.genderType),
				infectType:  toStr(row.infectType),
				diagType:    toStr(row.diagType),
				icd10Code:   toStr(row.icd10Code),
				vcode:       toStr(row.vcode),
				minAge:      parseInt(toIntStr(row.minAge), 10) || 0,
				maxAge:      parseInt(toIntStr(row.maxAge), 10) || 999,
				descInfo:    toStr(row.descInfo)
			};
		}

		// DB 컬럼 정의
		var dbColumns = [
			{ key: 'diagCode',    label: '진단코드',   required: true },
			{ key: 'startDt',     label: '적용시작일자(없으면 20000101)', required: false },
			{ key: 'endDt',       label: '적용종료일자', required: false },
			{ key: 'korDiagName', label: '한글상병명', required: false },
			{ key: 'engDiagName', label: '영문상병명', required: false },
			{ key: 'genderType',  label: '성별구분',   required: false },
			{ key: 'infectType',  label: '법정감염병', required: false },
			{ key: 'diagType',    label: '상병구분(양한방)', required: false },
			{ key: 'icd10Code',   label: 'ICD10코드',  required: false },
			{ key: 'vcode',       label: '특정코드',   required: false },
			{ key: 'minAge',      label: '하한연령',   required: false },
			{ key: 'maxAge',      label: '상한연령',   required: false },
			{ key: 'descInfo',    label: '설명',       required: false }
		];

		// 자동매핑 키워드
		var autoMapKeywords = {
			'diagCode':    ['진단코드','상병코드','질병코드','diag_code','diagcode','kcd','kcd코드','코드','상병기호','기호','분류기호','상병분류기호'],
			'startDt':     ['적용시작일자','적용일자','시작일자','시작일','적용시작','start_dt','startdt','적용개시'],
			'endDt':       ['적용종료일자','종료일자','종료일','적용종료','end_dt','enddt','만료일'],
			'korDiagName': ['한글상병명','한글명','한글진단명','한글','kor','kor_diag_name'],
			'engDiagName': ['영문상병명','영문명','영문진단명','영문','eng','eng_diag_name'],
			'genderType':  ['성별구분','성별','gender','gender_type','남녀구분'],
			'infectType':  ['법정감염병구분','법정감염병','감염병','법정전염병','infect','infect_type'],
			'diagType':    ['양한방','양한방구분','양방/한방','양방한방','양/한방','진료구분','의료구분','한양구분','양한구분','양','한','상병구분','진단구분','diag_type','diagtype'],
			'icd10Code':   ['icd10','icd10코드','icd_10','icd10_code'],
			'vcode':       ['특정코드','vcode','v코드','v_code'],
			'minAge':      ['하한연령','최소연령','min_age','minage','하한'],
			'maxAge':      ['상한연령','최대연령','max_age','maxage','상한'],
			'descInfo':    ['설명','비고','desc','desc_info','descinfo','remark']
		};

		// 엑셀 업로드 모달 열기
		function excelUpload_Open() {
			console.log('[엑셀모듈-DISE] excelUpload_Open 호출됨');
			document.getElementById('excelFileInput').value = '';
			document.getElementById('excelRowCount').textContent = '';
			document.getElementById('excelMappingZone').style.display = 'none';
			document.getElementById('mappingFields').innerHTML = '';
			if (excelPreviewDT) { excelPreviewDT.destroy(); $('#excelPreviewTable').empty(); excelPreviewDT = null; }
			excelParsedData = [];
			excelHeaders = [];
			excelColumnMap = {};
			excelCachedFile = null;
			excelHasMultiSheet = false;
			excelSheetInfo = null; fn_ExcelSheetInfoShow();
			var _sb = document.getElementById('excelPreviewSearchBar');
			if (_sb) _sb.style.display = 'none';
			var _kw = document.getElementById('excelSearchKeyword');  if (_kw) _kw.value = '';
			var _cs = document.getElementById('excelSearchColumn');   if (_cs) _cs.innerHTML = '<option value="">전체 컬럼</option>';
			var _cn = document.getElementById('excelSearchResultCount'); if (_cn) _cn.textContent = '';

			$('#excelFileInput').off('change.reset').on('change.reset', function() {
				excelCachedFile = null; excelHasMultiSheet = false; excelParsedData = [];
			});

			excelModalClosable = false;
			$('#excelUploadModal').off('hide.bs.modal.lock').on('hide.bs.modal.lock', function(e) {
				if (!excelModalClosable) { e.preventDefault(); e.stopImmediatePropagation(); }
			});
			$("#excelUploadModal").modal('show');
		}

		function excelUpload_Close() {
			if (excelPreviewDT) { excelPreviewDT.destroy(); $('#excelPreviewTable').empty(); excelPreviewDT = null; }
			excelParsedData = [];
			excelCachedFile = null;
			excelModalClosable = true;
			$("#excelUploadModal").modal('hide');
		}

		// 엑셀 미리보기
		function fn_ExcelPreview() {
			console.log('[엑셀모듈-DISE] fn_ExcelPreview 호출됨');
			var fileInput = document.getElementById('excelFileInput');
			if (!fileInput.files || fileInput.files.length === 0) {
				Swal.fire({ title: '확인', text: '엑셀 파일을 선택하세요.', icon: 'warning', timer: 1500, showConfirmButton: false, customClass: { popup: 'small-swal' } });
				return;
			}
			var file = fileInput.files[0];
			var fileKey = file.name + '_' + file.size + '_' + file.lastModified;
			if (!excelHasMultiSheet && excelCachedFile === fileKey && excelParsedData.length > 0) {
				autoMapColumns();
				buildMappingUI();
				buildPreviewTable();
				return;
			}
			excelCachedFile = null;
			excelParsedData = [];
			excelHeaders = [];
			if (excelPreviewDT) { try { excelPreviewDT.destroy(); $('#excelPreviewTable').empty(); } catch(e) {} excelPreviewDT = null; }

			Swal.fire({
				title: '엑셀 읽는 중...',
				html: '<div id="excelProgress" style="font-size:14px;">파일 읽기 준비 중...</div>' +
				      '<div class="progress mt-2" style="height:20px;">' +
				      '<div id="excelProgressBar" class="progress-bar progress-bar-striped progress-bar-animated bg-info" style="width:0%">0%</div></div>',
				allowOutsideClick: false, allowEscapeKey: false, showConfirmButton: false,
				customClass: { popup: 'small-swal' }
			});

			// [2026-12-14] 엑셀 읽기를 백그라운드(워커)로 — 큰 파일을 읽는 동안 화면이 멈춰 「응답 없는 페이지」가 뜨던 것.
			//   워커를 못 쓰는 환경(라이브러리를 못 받음 등)이면 아래 종전 방식 그대로 읽는다.
			if (window.wnnExcelRead && !window._excelNoWorker) {
				// 진행 막대 : 0~45% 파일 열기(경과 시간) · 45~60% 시트 변환 · 60~90% 줄 받기 · 그 뒤 표 만들기
				var wBar = function(text, pct) {
					if (text) $('#excelProgress').text(text);
					if (pct != null) $('#excelProgressBar').css({ 'transition': 'width .4s linear', 'width': pct + '%' }).text(pct + '%');
				};
				wBar('엑셀 파일 여는 중...', 5);
				var wTotal = 0, wMulti = false;
				var wProgressBox = function(text) {
					Swal.fire({
						title: '엑셀 읽는 중...',
						html: '<div id="excelProgress" style="font-size:14px;">' + text + '</div>' +
						      '<div class="progress mt-2" style="height:20px;">' +
						      '<div id="excelProgressBar" class="progress-bar progress-bar-striped progress-bar-animated bg-info" style="width:15%">15%</div></div>',
						allowOutsideClick: false, allowEscapeKey: false, showConfirmButton: false,
						customClass: { popup: 'small-swal' }
					});
				};
				var wStarted = wnnExcelRead(file, {
					sheets: function(list, pick, cancel) {
						excelHasMultiSheet = (list.length > 1);
						if (list.length > 1) {
							Swal.close();
							fn_ExcelSheetPick(list, function(picked) {
								wMulti = picked.length > 1;
								wProgressBox('시트 ' + picked.length + '개 변환 중...');
								pick(picked);
							}, function() {
								cancel();
								excelCachedFile = null;
								document.getElementById('excelFileInput').value = '';
							});
						} else {
							pick(null);
						}
					},
					progress: function(text, pct) { wBar(text, pct); },
					header: function(headers, total, info) {
						excelHeaders = headers;
						excelParsedData = [];
						wTotal = total;
						excelSheetInfo = wMulti ? info : null;
					},
					rows: function(rows) {
						var hl = excelHeaders.length;
						for (var i = 0; i < rows.length; i++) {
							var src = rows[i], row = {};
							for (var j = 0; j < hl; j++) row[excelHeaders[j]] = src[j];
							row._rowIdx = excelParsedData.length;
							excelParsedData.push(row);
						}
						wBar('데이터 받는 중... (' + excelParsedData.length.toLocaleString() + ' / ' + wTotal.toLocaleString() + '건)',
						     Math.round(60 + (excelParsedData.length / (wTotal || 1)) * 30));
					},
					done: function() { finishPreview(); },
					empty: function() {
						Swal.close();
						Swal.fire({ title: '확인', text: '엑셀에 데이터가 없습니다. (머리글 + 1줄 이상 필요)', icon: 'warning', showConfirmButton: true, customClass: { popup: 'small-swal' } });
					},
					error: function(message) {
						Swal.close();
						Swal.fire({ title: '오류', text: '파싱 실패: ' + message, icon: 'error', showConfirmButton: true, customClass: { popup: 'small-swal' } });
					},
					fallback: function() {
						console.warn('[엑셀] 워커 사용 불가 → 종전 방식으로 읽습니다');
						window._excelNoWorker = true;
						fn_ExcelPreview();
					}
				});
				if (wStarted) return;
			}

			var reader = new FileReader();
			reader.onload = function(e) {
				$('#excelProgress').text('엑셀 파일 파싱 중...');
				$('#excelProgressBar').css({ 'width': '10%', 'transition': 'width 8s ease-out' }).text('파싱 중...');
				requestAnimationFrame(function() { $('#excelProgressBar').css('width', '45%'); });

				setTimeout(function() {
					try {
						var buf = new Uint8Array(e.target.result);
						e.target.result = null; // raw ArrayBuffer 즉시 해제
						var workbook = XLSX.read(buf, { type: 'array', dense: true, cellDates: true });
						buf = null; // 파싱 후 원본 바이트 해제
						console.log('[엑셀-DISE] 시트수:', workbook.SheetNames.length);

						var dataSheetNames = workbook.SheetNames.slice();
						excelHasMultiSheet = (dataSheetNames.length > 1);

						// [2026-12-14] 시트 여러 개를 한 번에 — 머리글(1행) 이름으로 열을 맞춰 한 목록으로 합친다.
						//   · 첫 시트의 머리글이 기준, 뒤 시트에만 있는 머리글은 뒤에 덧붙인다(그 열은 앞 시트 행에서 빈 값).
						//   · 머리글 이름이 다르면 같은 열로 안 묶인다 → 아래 안내 줄에 「머리글 다름」으로 알려 준다.
						var parseMulti = function(names) {
							try {
								var merged = null, info = [], skipped = [], diff = [];
								for (var ni = 0; ni < names.length; ni++) {
									var nm = names[ni];
									var mws = workbook.Sheets[nm];
									if (mws && !mws['!ref'] && mws['!data'] && mws['!data'].length > 0) {
										mws['!ref'] = XLSX.utils.encode_range({ s: { r: 0, c: 0 }, e: { r: mws['!data'].length - 1, c: (mws['!data'][0] || []).length - 1 } });
									}
									if (!mws || !mws['!ref']) { skipped.push(nm); continue; }
									$('#excelProgress').text(nm + ' 시트 변환 중... (' + (ni + 1) + ' / ' + names.length + ')');
									var jd = XLSX.utils.sheet_to_json(mws, { header: 1, defval: '' });
									workbook.Sheets[nm] = null; mws = null;
									if (!jd.length) { skipped.push(nm); continue; }
									var hdr = jd[0].map(function(h) { return String(h).trim(); });
									var map = null;   // null = 첫 시트(열 자리 그대로)
									if (!merged) {
										merged = [hdr.slice()];
									} else {
										map = []; var used = {}, added = false;
										for (var hj = 0; hj < hdr.length; hj++) {
											if (hdr[hj] === '') { map[hj] = -1; continue; }
											var idx = merged[0].indexOf(hdr[hj]);
											while (idx >= 0 && used[idx]) idx = merged[0].indexOf(hdr[hj], idx + 1);   // 같은 이름 머리글이 둘이면 다음 자리
											if (idx < 0) { merged[0].push(hdr[hj]); idx = merged[0].length - 1; added = true; }
											used[idx] = true; map[hj] = idx;
										}
										if (added) diff.push(nm);
									}
									var cnt = 0;
									for (var ri = 1; ri < jd.length; ri++) {
										var srow = jd[ri], has = false;
										for (var rc = 0; rc < srow.length; rc++) {
											if (srow[rc] !== '' && srow[rc] !== null && srow[rc] !== undefined) { has = true; break; }
										}
										if (!has) continue;
										if (map) {
											var orow = [];
											for (var mj = 0; mj < srow.length; mj++) { if (map[mj] >= 0) orow[map[mj]] = srow[mj]; }
											srow = orow;
										}
										merged.push(srow); cnt++;
									}
									jd = null;
									if (cnt === 0) skipped.push(nm); else info.push({ name: nm, cnt: cnt });
								}
								workbook = null;
								if (!merged || merged.length < 2) {
									Swal.close();
									Swal.fire({ title: '확인', text: '고른 시트에 데이터가 없습니다.', icon: 'warning', showConfirmButton: true, customClass: { popup: 'small-swal' } });
									return;
								}
								excelSheetInfo = { list: info, skipped: skipped, diff: diff };
								processJsonData(merged);
							} catch(ex3) {
								console.error('[엑셀-DISE] 여러 시트 파싱 오류:', ex3);
								Swal.close();
								Swal.fire({ title: '오류', text: '파싱 실패: ' + ex3.message, icon: 'error', showConfirmButton: true, customClass: { popup: 'small-swal' } });
							}
						};

						var continueParse = function(forcedSheetName) {
							excelSheetInfo = null;
							if (forcedSheetName && typeof forcedSheetName !== 'string') {
								if (forcedSheetName.length > 1) { parseMulti(forcedSheetName); return; }
								forcedSheetName = forcedSheetName[0] || null;
							}
							try {
								var ws = null;
								var usedSheetName = '';
								if (forcedSheetName) {
									ws = workbook.Sheets[forcedSheetName];
									usedSheetName = forcedSheetName;
									if (ws && !ws['!ref'] && ws['!data'] && ws['!data'].length > 0) {
										ws['!ref'] = XLSX.utils.encode_range({ s: { r: 0, c: 0 }, e: { r: ws['!data'].length - 1, c: (ws['!data'][0] || []).length - 1 } });
									}
								} else {
									for (var si = 0; si < workbook.SheetNames.length; si++) {
										var tmpWs = workbook.Sheets[workbook.SheetNames[si]];
										if (tmpWs && tmpWs['!ref']) { ws = tmpWs; usedSheetName = workbook.SheetNames[si]; break; }
									}
									if (!ws) {
										for (var si2 = 0; si2 < workbook.SheetNames.length; si2++) {
											var tmpWs2 = workbook.Sheets[workbook.SheetNames[si2]];
											if (tmpWs2) {
												var keys2 = Object.keys(tmpWs2).filter(function(k){ return k[0] !== '!'; });
												if (keys2.length > 0) { ws = tmpWs2; usedSheetName = workbook.SheetNames[si2]; break; }
											}
										}
									}
									if (!ws) {
										for (var si3 = 0; si3 < workbook.SheetNames.length; si3++) {
											var tmpWs3 = workbook.Sheets[workbook.SheetNames[si3]];
											if (tmpWs3 && tmpWs3['!data'] && tmpWs3['!data'].length > 0) {
												ws = tmpWs3;
												usedSheetName = workbook.SheetNames[si3];
												ws['!ref'] = XLSX.utils.encode_range({ s: { r: 0, c: 0 }, e: { r: ws['!data'].length - 1, c: (ws['!data'][0] || []).length - 1 } });
												break;
											}
										}
									}
								}
								if (!ws) {
									Swal.close();
									Swal.fire({ title: '확인', text: '엑셀에 데이터가 없습니다.', icon: 'warning', timer: 2000, showConfirmButton: true, customClass: { popup: 'small-swal' } });
									return;
								}
								console.log('[엑셀-DISE] 사용 시트:', usedSheetName);
								$('#excelProgressBar').css({ 'transition': 'none', 'width': '50%' }).text('50%');
								$('#excelProgress').text(usedSheetName + ' 시트 변환 중...');
								var jsonData = XLSX.utils.sheet_to_json(ws, { header: 1, defval: '' });
								// 워크북/시트 전체 참조 해제
								if (workbook && workbook.Sheets) {
									for (var _sn in workbook.Sheets) { workbook.Sheets[_sn] = null; }
								}
								ws = null; workbook = null;
								// 빈 행을 새 배열에 복사하지 않고 원본 jsonData를 in-place 압축
								var writeIdx = 1;
								for (var i = 1; i < jsonData.length; i++) {
									var row = jsonData[i];
									var hasData = false;
									for (var c = 0; c < row.length; c++) {
										if (row[c] !== '' && row[c] !== null && row[c] !== undefined) { hasData = true; break; }
									}
									if (hasData) {
										if (writeIdx !== i) {
											jsonData[writeIdx] = row;
											jsonData[i] = null; // 이동 후 원본 슬롯 해제
										}
										writeIdx++;
									} else {
										jsonData[i] = null; // 버릴 행 해제
									}
								}
								jsonData.length = writeIdx;
								processJsonData(jsonData);
								jsonData = null;
							} catch(ex2) {
								console.error('[엑셀-DISE] 파싱 오류:', ex2);
								Swal.close();
								Swal.fire({ title: '오류', text: '파싱 실패: ' + ex2.message, icon: 'error', showConfirmButton: true, customClass: { popup: 'small-swal' } });
							}
						};

						if (dataSheetNames.length > 1) {
							Swal.close();
							// [2026-12-14] 시트를 여러 개 체크해서 한 번에 불러온다(종전 = 셀렉트로 하나만)
							var sheetRows = dataSheetNames.map(function(n) {
								var w = workbook.Sheets[n], rows = 0;
								try {
									if (w && w['!data']) rows = w['!data'].length;
									else if (w && w['!ref']) rows = XLSX.utils.decode_range(w['!ref']).e.r + 1;
								} catch(eR) { rows = 0; }
								return { name: n, rows: Math.max(0, rows - 1) };
							});
							fn_ExcelSheetPick(sheetRows, function(picked) {
								Swal.fire({
									title: '엑셀 읽는 중...',
									html: '<div id="excelProgress" style="font-size:14px;">시트 ' + picked.length + '개 변환 중...</div>' +
									      '<div class="progress mt-2" style="height:20px;">' +
									      '<div id="excelProgressBar" class="progress-bar progress-bar-striped progress-bar-animated bg-info" style="width:50%">50%</div></div>',
									allowOutsideClick: false,
									allowEscapeKey: false,
									showConfirmButton: false,
									customClass: { popup: 'small-swal' }
								});
								setTimeout(function() { continueParse(picked); }, 50);
							}, function() {
								excelCachedFile = null;
								document.getElementById('excelFileInput').value = '';
							});
							return;
						}
						continueParse(null);
						return;
					} catch(ex) {
						console.error('[엑셀-DISE] 오류:', ex);
						Swal.close();
						Swal.fire({ title: '오류', text: '파싱 실패: ' + ex.message, icon: 'error', showConfirmButton: true, customClass: { popup: 'small-swal' } });
					}
				}, 100);
			};
			reader.readAsArrayBuffer(file);
		}

		// [2026-12-14] 시트 선택 창 — 체크박스로 여러 개 고른다.
		//   rows = [{name, rows(머리글 뺀 줄 수)}], onOk(고른 시트 이름 배열), onCancel()
		//   모양은 ui-message(흰 카드·둥근 16·넓은 색 단추)와 맞췄다. 이 화면은 ui-message.js 를 싣지 않아 CSS 를 여기서 넣는다.
		function fn_ExcelSheetPick(rows, onOk, onCancel) {
			var esc = function(v) { return String(v == null ? '' : v).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;'); };
			if (!document.getElementById('xspStyle')) {
				var st = document.createElement('style'); st.id = 'xspStyle';
				st.textContent = ''
					+ '.xsp-bd{position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(0,0,0,.45);z-index:20000;display:flex;align-items:center;justify-content:center;}'
					+ '.xsp-box{background:#fff;border-radius:16px;width:460px;max-width:94vw;max-height:86vh;display:flex;flex-direction:column;padding:22px 24px 18px;box-shadow:0 14px 44px rgba(0,0,0,.28);}'
					+ '.xsp-t{font-size:18px;font-weight:800;color:#20303a;text-align:center;}'
					+ '.xsp-s{font-size:13.5px;color:#667;text-align:center;margin:6px 0 12px;line-height:1.5;}'
					+ '.xsp-all{display:flex;align-items:center;gap:8px;padding:7px 12px;font-size:13.5px;font-weight:700;color:#345;border-bottom:1px solid #e4e8ee;cursor:pointer;margin:0;}'
					+ '.xsp-list{overflow-y:auto;border:1px solid #e4e8ee;border-top:none;border-radius:0 0 10px 10px;min-height:60px;}'
					+ '.xsp-head{border:1px solid #e4e8ee;border-bottom:none;border-radius:10px 10px 0 0;background:#f6f8fb;}'
					+ '.xsp-row{display:flex;align-items:center;gap:8px;padding:9px 12px;font-size:14.5px;color:#223;cursor:pointer;margin:0;border-bottom:1px solid #f0f2f5;}'
					+ '.xsp-row:last-child{border-bottom:none;}'
					+ '.xsp-row:hover{background:#f3f8ff;}'
					+ '.xsp-row.on{background:#eaf3ff;}'
					+ '.xsp-row.empty{color:#a0a7b0;}'
					+ '.xsp-row input,.xsp-all input{width:17px;height:17px;flex:0 0 auto;margin:0;cursor:pointer;}'
					+ '.xsp-nm{flex:1 1 auto;min-width:0;word-break:break-all;}'
					+ '.xsp-cnt{flex:0 0 auto;font-size:12.5px;color:#7a8594;}'
					+ '.xsp-note{font-size:12.5px;color:#7a8594;margin-top:10px;line-height:1.5;}'
					+ '.xsp-err{font-size:13px;color:#dc3545;min-height:19px;margin-top:6px;text-align:center;}'
					+ '.xsp-act{display:flex;gap:8px;margin-top:8px;}'
					+ '.xsp-btn{border:none;border-radius:10px;padding:11px 0;font-size:15px;font-weight:600;cursor:pointer;flex:1;}'
					+ '.xsp-cancel{background:#eef0f3;color:#444;}.xsp-cancel:hover{background:#e2e5ea;}'
					+ '.xsp-ok{background:#0d6efd;color:#fff;flex:2;}.xsp-ok:hover{background:#0b5ed7;}';
				document.head.appendChild(st);
			}
			var old = document.getElementById('xspBd'); if (old && old.parentNode) old.parentNode.removeChild(old);
			var h = '';
			for (var i = 0; i < rows.length; i++) {
				var unknown = (rows[i].rows == null);          // 줄 수를 모르는 시트(파일에 크기 정보가 없음)
				var empty = !unknown && rows[i].rows <= 0;
				h += '<label class="xsp-row' + (i === 0 ? ' on' : '') + (empty ? ' empty' : '') + '">'
				   + '<input type="checkbox" class="xsp-chk" data-i="' + i + '"' + (i === 0 ? ' checked' : '') + '>'
				   + '<span class="xsp-nm">' + esc(rows[i].name) + '</span>'
				   + '<span class="xsp-cnt">' + (unknown ? '' : (empty ? '빈 시트' : Number(rows[i].rows).toLocaleString() + '줄')) + '</span></label>';
			}
			var bd = document.createElement('div'); bd.id = 'xspBd'; bd.className = 'xsp-bd';
			bd.innerHTML = '<div class="xsp-box">'
				+ '<div class="xsp-t">불러올 시트 선택</div>'
				+ '<div class="xsp-s">이 파일에는 시트가 <b>' + rows.length + '개</b> 있습니다. 불러올 시트를 <b>모두 체크</b>하세요.</div>'
				+ '<div class="xsp-head"><label class="xsp-all"><input type="checkbox" id="xspAll"> 전체 선택</label></div>'
				+ '<div class="xsp-list">' + h + '</div>'
				+ '<div class="xsp-note">※ 여러 시트는 <b>1행 머리글 이름</b>으로 열을 맞춰 한 목록으로 합칩니다. 머리글이 서로 다른 시트는 따로 불러오세요.</div>'
				+ '<div class="xsp-err" id="xspErr"></div>'
				+ '<div class="xsp-act"><button type="button" class="xsp-btn xsp-cancel" id="xspCancel">취소</button>'
				+ '<button type="button" class="xsp-btn xsp-ok" id="xspOk">불러오기</button></div></div>';
			document.body.appendChild(bd);
			var chks = bd.querySelectorAll('.xsp-chk'), all = bd.querySelector('#xspAll'), okBtn = bd.querySelector('#xspOk'), err = bd.querySelector('#xspErr');
			var sync = function() {
				var n = 0;
				for (var k = 0; k < chks.length; k++) {
					if (chks[k].checked) n++;
					chks[k].parentNode.classList.toggle('on', chks[k].checked);
				}
				all.checked = (n === chks.length); all.indeterminate = (n > 0 && n < chks.length);
				okBtn.textContent = n > 0 ? '시트 ' + n + '개 불러오기' : '불러오기';
				okBtn.style.opacity = n > 0 ? '1' : '.55';
				if (n > 0) err.textContent = '';
			};
			var close = function() { document.removeEventListener('keydown', onKey, true); if (bd.parentNode) bd.parentNode.removeChild(bd); };
			var onKey = function(e) { if (e.key === 'Escape') { e.stopPropagation(); close(); if (onCancel) onCancel(); } };
			document.addEventListener('keydown', onKey, true);
			bd.addEventListener('change', function(e) {
				if (e.target === all) { for (var k = 0; k < chks.length; k++) chks[k].checked = all.checked; }
				sync();
			});
			bd.querySelector('#xspCancel').onclick = function() { close(); if (onCancel) onCancel(); };
			okBtn.onclick = function() {
				var picked = [];
				for (var k = 0; k < chks.length; k++) { if (chks[k].checked) picked.push(rows[+chks[k].getAttribute('data-i')].name); }
				if (!picked.length) { err.textContent = '불러올 시트를 하나 이상 체크하세요.'; return; }
				close(); onOk(picked);
			};
			sync();
		}

		// [2026-12-14] 여러 시트를 합쳐 불러왔을 때 — 어느 시트에서 몇 건 왔는지 매핑 영역 위에 한 줄로 남긴다
		function fn_ExcelSheetInfoShow() {
			var box = document.getElementById('excelSheetInfoBar');
			var zone = document.getElementById('excelMappingZone');
			if (!excelSheetInfo || !excelSheetInfo.list || !excelSheetInfo.list.length) { if (box) box.style.display = 'none'; return; }
			if (!box && zone && zone.parentNode) {
				box = document.createElement('div'); box.id = 'excelSheetInfoBar';
				box.style.cssText = 'margin:0 0 8px;padding:7px 12px;background:#eef6ff;border:1px solid #cfe2ff;border-radius:8px;font-size:13px;color:#234;line-height:1.6;';
				zone.parentNode.insertBefore(box, zone);
			}
			if (!box) return;
			var esc = function(v) { return String(v == null ? '' : v).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;'); };
			var tot = 0, parts = [];
			for (var i = 0; i < excelSheetInfo.list.length; i++) {
				tot += excelSheetInfo.list[i].cnt;
				parts.push(esc(excelSheetInfo.list[i].name) + ' <b>' + excelSheetInfo.list[i].cnt.toLocaleString() + '</b>건');
			}
			var t = '📑 시트 <b>' + excelSheetInfo.list.length + '개</b>를 합쳐 <b>' + tot.toLocaleString() + '건</b> — ' + parts.join(' · ');
			if (excelSheetInfo.skipped.length) t += '<br><span style="color:#8a6d00;">빈 시트라 건너뜀 : ' + esc(excelSheetInfo.skipped.join(', ')) + '</span>';
			if (excelSheetInfo.diff.length) t += '<br><span style="color:#dc3545;">머리글이 첫 시트와 다름 : ' + esc(excelSheetInfo.diff.join(', ')) + ' — 그 열은 매핑이 안 될 수 있으니 미리보기를 확인하세요.</span>';
			box.innerHTML = t; box.style.display = '';
		}

		// 파싱된 jsonData → excelParsedData + 미리보기
		function processJsonData(jsonData) {
			if (jsonData.length < 2) {
				Swal.close();
				Swal.fire({ title: '확인', text: '데이터가 부족합니다. (최소 헤더 + 1행)', icon: 'warning', timer: 2000, showConfirmButton: false, customClass: { popup: 'small-swal' } });
				return;
			}
			$('#excelProgress').text('데이터 변환 중... (총 ' + (jsonData.length - 1) + '건)');
			$('#excelProgressBar').css('width', '50%').text('50%');
			excelHeaders = jsonData[0].map(function(h) { return String(h).trim(); });
			jsonData[0] = null; // 헤더 행 즉시 해제
			var totalData = jsonData.length - 1;
			var headers = excelHeaders;
			var headerLen = headers.length;
			excelParsedData = new Array(totalData); // 사전 할당
			var chunkSize = 2000; // 2000으로 축소 - 피크 메모리 감소
			var chunkIdx = 0;

			function processChunk() {
				var start = chunkIdx * chunkSize + 1;
				var end = Math.min(start + chunkSize, jsonData.length);
				for (var i = start; i < end; i++) {
					var src = jsonData[i];
					if (!src) { excelParsedData[i - 1] = {}; continue; }
					var row = {};
					for (var j = 0; j < headerLen; j++) {
						var cellVal = src[j];
						if (cellVal === undefined || cellVal === null || cellVal === '') {
							row[headers[j]] = '';
						} else if (cellVal instanceof Date && !isNaN(cellVal.getTime())) {
							var dyy = cellVal.getFullYear();
							var dmm = ('0' + (cellVal.getMonth() + 1)).slice(-2);
							var ddd = ('0' + cellVal.getDate()).slice(-2);
							row[headers[j]] = dyy + '-' + dmm + '-' + ddd;
						} else {
							row[headers[j]] = (typeof cellVal === 'string') ? cellVal.trim() : String(cellVal).trim();
						}
					}
					row._rowIdx = i - 1; // DataTable 인덱스 사전 부여 (tableData 복사 불필요)
					excelParsedData[i - 1] = row;
					jsonData[i] = null; // 원본 행 즉시 해제 → jsonData 메모리 점진적 반납
				}
				var pct = Math.round(50 + (end / jsonData.length) * 40);
				$('#excelProgressBar').css('width', pct + '%').text(pct + '%');
				$('#excelProgress').text('데이터 변환 중... (' + end + ' / ' + totalData + '건)');
				chunkIdx++;
				if (end < jsonData.length) {
					setTimeout(processChunk, 0);
				} else {
					jsonData.length = 0;
					jsonData = null;
					finishPreview();
				}
			}
			setTimeout(processChunk, 0);
		}

		function finishPreview() {
			$('#excelProgress').text('컬럼 자동 매핑 중...');
			$('#excelProgressBar').css('width', '92%').text('92%');
			autoMapColumns();
			buildMappingUI();
			fn_ExcelSheetInfoShow();
			$('#excelProgress').text('미리보기 테이블 생성 중...');
			$('#excelProgressBar').css('width', '96%').text('96%');
			setTimeout(function() {
				buildPreviewTable();
				$('#excelProgressBar').css('width', '100%').text('100%');
				$('#excelProgress').text('완료! 총 ' + excelParsedData.length + '건 로드됨');
				var fi = document.getElementById('excelFileInput');
				if (fi && fi.files && fi.files[0] && !excelHasMultiSheet) {
					var f = fi.files[0];
					excelCachedFile = f.name + '_' + f.size + '_' + f.lastModified;
				} else {
					excelCachedFile = null;
				}
				setTimeout(function() { Swal.close(); }, 500);
			}, 0);
		}

		// 자동 매핑 (1차 exact match → 2차 substring match)
		function autoMapColumns() {
			excelColumnMap = {};
			var usedHeaders = {};

			// 1차: 정확히 일치(exact match) 우선 매핑
			for (var i = 0; i < excelHeaders.length; i++) {
				var hdr     = excelHeaders[i];
				var hdrNorm = hdr.toLowerCase().replace(/[\s_\-\/]/g, '');
				for (var dbKey in autoMapKeywords) {
					if (excelColumnMap[dbKey]) continue;
					var keywords = autoMapKeywords[dbKey];
					for (var k = 0; k < keywords.length; k++) {
						var kw = keywords[k].toLowerCase().replace(/[\s_\-\/]/g, '');
						if (hdrNorm === kw) {
							excelColumnMap[dbKey] = hdr;
							usedHeaders[hdr] = true;
							break;
						}
					}
				}
			}

			// 2차: 부분 일치(substring match) — 1차에서 안된 것만, 2글자 이상 키워드만
			for (var i = 0; i < excelHeaders.length; i++) {
				var hdr     = excelHeaders[i];
				if (usedHeaders[hdr]) continue;
				var hdrNorm = hdr.toLowerCase().replace(/[\s_\-\/]/g, '');
				for (var dbKey in autoMapKeywords) {
					if (excelColumnMap[dbKey]) continue;
					var keywords = autoMapKeywords[dbKey];
					for (var k = 0; k < keywords.length; k++) {
						var kw = keywords[k].toLowerCase().replace(/[\s_\-\/]/g, '');
						if (kw.length < 2) continue; // 1글자 키워드(양/한)는 exact match만 허용
						if (hdrNorm.indexOf(kw) !== -1 || kw.indexOf(hdrNorm) !== -1) {
							excelColumnMap[dbKey] = hdr;
							usedHeaders[hdr] = true;
							break;
						}
					}
				}
			}
			console.log('[엑셀-DISE] 자동매핑 결과:', excelColumnMap);
		}

		// 매핑 UI
		function buildMappingUI() {
			document.getElementById('excelMappingZone').style.display = '';
			var zone = document.getElementById('mappingFields');
			zone.innerHTML = '';
			for (var i = 0; i < dbColumns.length; i++) {
				var col = dbColumns[i];
				var div = document.createElement('div');
				div.className = 'col-sm-3 col-md-2 mb-1';
				div.style.fontSize = '11px';
				var label = document.createElement('label');
				label.style.fontSize = '11px';
				label.style.marginBottom = '0';
				label.textContent = col.label + (col.required ? ' *' : '');
				if (col.required) label.style.color = '#dc3545';
				var select = document.createElement('select');
				select.className = 'form-control form-control-sm';
				select.id = 'map_' + col.key;
				select.style.fontSize = '11px';
				select.innerHTML = '<option value="">-- 미매핑 --</option>';
				for (var j = 0; j < excelHeaders.length; j++) {
					var selected = (excelColumnMap[col.key] === excelHeaders[j]) ? ' selected' : '';
					select.innerHTML += '<option value="' + excelHeaders[j] + '"' + selected + '>' + excelHeaders[j] + '</option>';
				}
				select.style.backgroundColor = select.value ? '' : '#ffe0e0';
				select.onchange = function() { this.style.backgroundColor = this.value ? '' : '#ffe0e0'; };
				div.appendChild(label);
				div.appendChild(select);
				zone.appendChild(div);
			}
		}

		function getCurrentMapping() {
			var map = {};
			for (var i = 0; i < dbColumns.length; i++) {
				var sel = document.getElementById('map_' + dbColumns[i].key);
				if (sel && sel.value) map[dbColumns[i].key] = sel.value;
			}
			return map;
		}

		// 미리보기 검색
		function fn_ExcelPreviewSearch() {
			if (!excelPreviewDT) return;
			var colIdx = document.getElementById('excelSearchColumn').value;
			var kw = document.getElementById('excelSearchKeyword').value || '';
			excelPreviewDT.search('').columns().search('');
			if (colIdx === '') excelPreviewDT.search(kw);
			else excelPreviewDT.column(parseInt(colIdx, 10)).search(kw);
			excelPreviewDT.draw();
			var cnt = excelPreviewDT.page.info().recordsDisplay;
			document.getElementById('excelSearchResultCount').textContent = '검색결과: ' + cnt + '건';
		}
		function fn_ExcelPreviewSearchReset() {
			if (!excelPreviewDT) return;
			document.getElementById('excelSearchColumn').value = '';
			document.getElementById('excelSearchKeyword').value = '';
			excelPreviewDT.search('').columns().search('').draw();
			document.getElementById('excelSearchResultCount').textContent = '';
		}

		// 미리보기 테이블 생성
		function buildPreviewTable() {
			if (excelPreviewDT) { excelPreviewDT.destroy(); $('#excelPreviewTable').empty(); excelPreviewDT = null; }
			var previewCols = [
				{ data: null, title: '<input type="checkbox" id="excelSelectAll">', orderable: false, searchable: false, className: 'dt-body-center', width: '30px',
				  render: function(data, type, row, meta) { return '<input type="checkbox" class="excel-chk" data-idx="' + row._rowIdx + '">'; } },
				{ data: null, title: 'No', orderable: false, className: 'dt-body-center', width: '40px',
				  render: function(data, type, row, meta) { return row._rowIdx + 1; } }
			];
			for (var i = 0; i < excelHeaders.length; i++) {
				(function(header) {
					previewCols.push({
						data: header, title: header, defaultContent: '', className: 'dt-body-left',
						render: function(data, type) {
							if (type === 'display' && data && String(data).length > 100) {
								var safe = $('<span>').text(data).html();
								return '<span title="' + safe + '">' + $('<span>').text(String(data).substr(0, 100)).html() + '...</span>';
							}
							return data;
						}
					});
				})(excelHeaders[i]);
			}
			// tableData 복사 제거: processJsonData에서 _rowIdx를 이미 부여했으므로 원본을 그대로 사용
			excelPreviewDT = $('#excelPreviewTable').DataTable({
				// [2026-12-14] 줄을 통째로 넘기지 않는다 — 표는 보이는 쪽만 달라고 하고, 쪽·검색·정렬은 wnnExcelLocalAjax 가 배열에서 한다
				serverSide: true,
				ajax: wnnExcelLocalAjax(function() { return excelParsedData; }, function() { return excelHeaders; }, 2),
				columns: previewCols,
				scrollX: true, scrollY: 350,
				paging: true, pageLength: 50,
				lengthMenu: [50, 100, 200, 500],
				ordering: true, searching: true, info: true,
				deferRender: true, processing: true,
				language: {
					search: "검색 : ", emptyTable: "데이터가 없습니다.",
					lengthMenu: "_MENU_",
					info: "현재 _START_ - _END_ / 총 _TOTAL_건",
					infoEmpty: "데이터 없음", processing: "처리 중...",
					paginate: { "next": "다음", "previous": "이전" }
				},
				rowCallback: function(row, data, index) { $(row).find('td').css('padding', '1px 4px'); }
			});
			document.getElementById('excelRowCount').textContent = '총 ' + excelParsedData.length + '건';

			// 검색창 설정
			(function setupPreviewSearch() {
				var searchBar = document.getElementById('excelPreviewSearchBar');
				var colSelect = document.getElementById('excelSearchColumn');
				var kwInput = document.getElementById('excelSearchKeyword');
				if (!searchBar || !colSelect || !kwInput) return;
				searchBar.style.display = '';
				colSelect.innerHTML = '<option value="">전체 컬럼</option>';
				for (var i = 0; i < excelHeaders.length; i++) {
					var dtColIdx = i + 2;
					colSelect.innerHTML += '<option value="' + dtColIdx + '">' + excelHeaders[i] + '</option>';
				}
				kwInput.value = '';
				document.getElementById('excelSearchResultCount').textContent = '';
				$(kwInput).off('keydown.preview').on('keydown.preview', function(e) {
					if (e.key === 'Enter') { e.preventDefault(); fn_ExcelPreviewSearch(); }
				});
			})();

			excelCheckedSet = new Set();
			var totalRowCount = excelParsedData.length;
			$('#excelSelectAll').off('click').on('click', function() {
				var checked = this.checked;
				if (checked) { for (var i = 0; i < totalRowCount; i++) excelCheckedSet.add(i); }
				else excelCheckedSet.clear();
				$('.excel-chk').each(function() { $(this).prop('checked', checked); });
			});
			$('#excelPreviewTable tbody').off('change', '.excel-chk').on('change', '.excel-chk', function() {
				var idx = $(this).data('idx');
				if (this.checked) excelCheckedSet.add(idx);
				else { excelCheckedSet.delete(idx); $('#excelSelectAll').prop('checked', false); }
				if (excelCheckedSet.size === totalRowCount) $('#excelSelectAll').prop('checked', true);
			});
			excelPreviewDT.on('draw', function() {
				$('.excel-chk').each(function() {
					var idx = $(this).data('idx');
					$(this).prop('checked', excelCheckedSet.has(idx));
				});
			});
		}

		// 전체 저장 / 선택 저장
		function fn_ExcelSaveAll() { fn_ExcelSaveCore(true); }
		function fn_ExcelSaveSelected() { fn_ExcelSaveCore(false); }

		function fn_ExcelSaveCore(saveAll) {
			if (!excelPreviewDT) {
				Swal.fire({ title: '확인', text: '먼저 미리보기를 실행하세요.', icon: 'warning', timer: 1500, showConfirmButton: false, customClass: { popup: 'small-swal' } });
				return;
			}
			var map = getCurrentMapping();
			if (!map.diagCode) { Swal.fire({ title: '확인', text: '진단코드 매핑을 선택하세요.', icon: 'warning', timer: 2000, showConfirmButton: true, customClass: { popup: 'small-swal' } }); return; }
			// 적용시작일자는 엑셀에 없으면 '20000101'로 자동 설정되므로 매핑 강제 X
			// 한글/영문 상병명은 빈값 허용이므로 매핑 강제 X

			// selectedRows 중간 복사 제거 → excelParsedData 를 직접 순회하며 변환
			var regUser = getCookie("s_userid") || '';
			var regIp = getCookie("s_connip") || '';
			var convertedRows = [];
			var skippedRows = 0;
			var totalPre = excelParsedData.length;
			if (totalPre === 0) {
				Swal.fire({ title: '확인', text: '저장할 데이터가 없습니다.', icon: 'warning', timer: 1500, showConfirmButton: false, customClass: { popup: 'small-swal' } });
				return;
			}
			if (!saveAll && excelCheckedSet.size === 0) {
				Swal.fire({ title: '확인', text: '저장할 행을 선택하세요.', icon: 'warning', timer: 1500, showConfirmButton: false, customClass: { popup: 'small-swal' } });
				return;
			}
			for (var i = 0; i < totalPre; i++) {
				if (!saveAll && !excelCheckedSet.has(i)) continue;
				var excelRow = excelParsedData[i];
				if (!excelRow) continue;
				var rawMapped = {};
				for (var dbKey in map) {
					var excelCol = map[dbKey];
					rawMapped[dbKey] = excelRow[excelCol] !== undefined ? excelRow[excelCol] : '';
				}
				var converted = convertRowToDbFormat(rawMapped);
				converted.regUser = regUser; converted.regIp = regIp;
				converted.updUser = regUser; converted.updIp = regIp;
				// 진단코드 없는 행 → 스킵 (필수값)
				if (!converted.diagCode) {
					skippedRows++;
					continue;
				}
				// 한글명/영문명 빈값 허용 (둘 다 빈값도 허용)
				if (!converted.korDiagName) converted.korDiagName = '';
				if (!converted.engDiagName) converted.engDiagName = '';
				convertedRows.push(converted);
			}
			if (convertedRows.length === 0) {
				Swal.fire({ title: '확인', text: '저장할 유효한 행이 없습니다. (진단코드 누락행: ' + skippedRows + '건)', icon: 'warning', timer: 2500, showConfirmButton: true, customClass: { popup: 'small-swal' } });
				return;
			}

			var confirmText = convertedRows.length + '건을 저장하시겠습니까?';
			if (skippedRows > 0) confirmText += '<br><small style="color:#999;">진단코드 누락 ' + skippedRows + '건은 자동 제외됨</small>';
			Swal.fire({
				title: '저장확인',
				html: confirmText,
				icon: 'question', showCancelButton: true,
				confirmButtonText: '예', cancelButtonText: '아니오',
				customClass: { popup: 'small-swal' }
			}).then(function(result) {
				if (result.isConfirmed) fn_BatchSave(convertedRows);
			});
		}

		// 배치 분할 저장 (덮어쓰기 모드는 순차, 건너뜀 모드는 병렬)
		function fn_BatchSave(allRows) {
			var dupMode = document.getElementById('excelDupOverwrite').checked ? 'update' : 'skip';
			// BATCH_SIZE 1000 (파라미터 한도 여유 확보)
			var BATCH_SIZE  = 1000;
			var CONCURRENCY = (dupMode === 'update') ? 1 : 4;

			// 덮어쓰기 모드: 같은 키(diagCode|startDt)가 같은 배치에 있어야 JOB_SEQ 충돌 없음
			if (dupMode === 'update') {
				allRows.sort(function(a, b) {
					var ka = (a.diagCode || '') + '|' + (a.startDt || '');
					var kb = (b.diagCode || '') + '|' + (b.startDt || '');
					return ka < kb ? -1 : (ka > kb ? 1 : 0);
				});
			}

			// 키 경계 보존 배치 슬라이싱
			var batches = [];
			var sIdx = 0;
			while (sIdx < allRows.length) {
				var eIdx = Math.min(sIdx + BATCH_SIZE, allRows.length);
				if (dupMode === 'update') {
					// 다음 행이 현재 배치 마지막 행과 같은 키면 한 배치에 포함
					while (eIdx < allRows.length) {
						var k1 = (allRows[eIdx-1].diagCode || '') + '|' + (allRows[eIdx-1].startDt || '');
						var k2 = (allRows[eIdx].diagCode || '') + '|' + (allRows[eIdx].startDt || '');
						if (k1 !== k2) break;
						eIdx++;
					}
				}
				batches.push({ start: sIdx, end: eIdx });
				sIdx = eIdx;
			}
			var totalBatches = batches.length;
			var totalSuccess = 0, totalDup = 0, totalFail = 0, totalUpd = 0;
			var finishedBatches = 0;
			var processedRows = 0;
			var nextBatchIdx = 0;
			var completed = false;

			var modeLabel = (dupMode === 'update') ? '순차(락경쟁회피)' : (CONCURRENCY + '병렬');
			Swal.fire({
				title: '저장 중...',
				html: '<div id="saveProgress">0 / ' + allRows.length + '건 처리 중... (' + modeLabel + ')</div>' +
				      '<div class="progress mt-2"><div id="saveProgressBar" class="progress-bar bg-success" style="width:0%">0%</div></div>',
				allowOutsideClick: false, allowEscapeKey: false, showConfirmButton: false,
				customClass: { popup: 'small-swal' }
			});

			function finalize() {
				if (completed) return;
				completed = true;
				var msg;
				if (dupMode === 'update') {
					// 덮어쓰기: 기존 전체 비활성화 후 신규 insert
					msg = '신규입력: ' + totalSuccess + '건';
					if (totalUpd > 0) msg += ', 기존비활성: ' + totalUpd + '건';
					if (totalFail > 0) msg += ', 실패: ' + totalFail + '건';
				} else {
					msg = '신규: ' + totalSuccess + '건';
					if (totalDup > 0) msg += ', 중복건너뜀: ' + totalDup + '건';
					if (totalFail > 0) msg += ', 실패: ' + totalFail + '건';
				}
				Swal.fire({
					title: '처리완료', text: msg,
					icon: totalFail > 0 ? 'warning' : 'success',
					confirmButtonText: '확인', customClass: { popup: 'small-swal' }
				});
				excelCheckedSet.clear();
				$('#excelSelectAll').prop('checked', false);
				$('.excel-chk').prop('checked', false);
				// 저장 완료 후 프리뷰 메모리 해제 (성공 시)
				if (totalFail === 0) {
					if (excelPreviewDT) { try { excelPreviewDT.destroy(); } catch(e) {} $('#excelPreviewTable').empty(); excelPreviewDT = null; }
					excelParsedData = [];
					excelHeaders = [];
					excelColumnMap = {};
				}
				allRows.length = 0;
				if (dataTable && typeof dataTable.ajax !== 'undefined') dataTable.ajax.reload();
			}

			function sendBatch(batchIdx, modeOverride) {
				var b = batches[batchIdx];
				var batchData = allRows.slice(b.start, b.end);
				var batchCount = batchData.length;
				var sendMode = modeOverride || dupMode;
				var payload = JSON.stringify(batchData);
				batchData = null; // 문자열화 후 배치 객체 배열은 해제

				$.ajax({
					type: "POST",
					url: "/base/diseCdExcelInsert.do?dupMode=" + encodeURIComponent(sendMode),
					data: payload,
					contentType: "application/json",
					dataType: "text",
					success: function(response) {
						try {
							var resp = JSON.parse(response);
							totalSuccess += (resp.successCnt || 0);
							totalDup     += (resp.dupCnt     || 0);
							totalFail    += (resp.failCnt    || 0);
							totalUpd     += (resp.updCnt     || 0);
						} catch(e) { totalFail += batchCount; }
					},
					error: function() { totalFail += batchCount; },
					complete: function() {
						payload = null;
						// 전송 완료한 배치 구간의 allRows 참조 해제 → 점진적 메모리 반납
						for (var r = b.start; r < b.end; r++) allRows[r] = null;
						finishedBatches++;
						processedRows += batchCount;
						var pct = Math.round((processedRows / allRows.length) * 100);
						$('#saveProgress').text(processedRows + ' / ' + allRows.length + '건 처리 중... (' + modeLabel + ' / 배치 ' + finishedBatches + '/' + totalBatches + ')');
						$('#saveProgressBar').css('width', pct + '%').text(pct + '%');
						if (finishedBatches >= totalBatches) finalize();
						else if (nextBatchIdx < totalBatches) sendNext();
					}
				});
			}

			function sendNext() {
				if (nextBatchIdx >= totalBatches) return;
				var batchIdx = nextBatchIdx++;
				sendBatch(batchIdx);
			}

			// 덮어쓰기 모드: 첫 배치를 'updateFirst'로 전송 → 서버가 전체 비활성화 + 첫 배치 insert
			// 완료 후 나머지 배치를 병렬 전송 (이제 mode=update, deactivate 없이 insert만)
			if (dupMode === 'update' && totalBatches > 0) {
				$('#saveProgress').text('전체 활성 행 비활성화 + 첫 배치 처리 중...');
				nextBatchIdx = 1;
				sendBatch(0, 'updateFirst');
				return;
			}
			var initial = Math.min(CONCURRENCY, totalBatches);
			for (var k = 0; k < initial; k++) sendNext();
		}
		</script>
		<!-- ============================================================== -->
		<!-- 엑셀 업로드 End -->
		<!-- ============================================================== -->

		