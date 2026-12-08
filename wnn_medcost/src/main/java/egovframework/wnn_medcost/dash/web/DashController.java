package egovframework.wnn_medcost.dash.web;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.util.ClientInfo;
import egovframework.wnn_medcost.dash.mapper.DashMapper;

/**
 * 위너넷 관리자 대시보드 자료 (2026-12-08)
 *   화면 : /WEB-INF/jsp/main/wnnDashboard.jsp (위너넷 병원으로 /user/dashboard.do 에 들어오면 보여준다)
 *   자료 : /dash/wnnDashData.do?ym=YYYYMM  (ym 이 없으면 전월)
 *   위너넷 병원(WINNER_YN='Y')으로 들어온 경우에만 내려준다.
 */
@Controller
@RequestMapping("/dash")
public class DashController {

	private static final Logger log = LoggerFactory.getLogger(DashController.class);

	@Resource(name = "DashMapper")
	private DashMapper dashMapper;

	/** 지금 들어와 있는 병원이 위너넷 자신인지 (쿠키 s_hospid 기준) */
	public static boolean isWnnHome(HttpServletRequest request, DashMapper mapper) {
		try {
			Map<String, String> ck = ClientInfo.getCookie(request);
			String hospCd = (ck == null) ? null : ck.get("s_hospid");
			if (hospCd == null || hospCd.trim().isEmpty()) return false;
			return mapper.selIsWnnHosp(hospCd.trim()) > 0;
		} catch (Exception ex) {
			log.warn(" 위너넷 병원 판별 실패 — 일반 대시보드로 보낸다", ex);
			return false;
		}
	}

	@RequestMapping(value = "/wnnDashData.do")
	@ResponseBody
	public Map<String, Object> wnnDashData(HttpServletRequest request,
			@RequestParam(value = "ym", required = false) String ym) {

		Map<String, Object> res = new LinkedHashMap<>();
		if (!isWnnHome(request, dashMapper)) {
			res.put("ok", false);
			res.put("msg", "위너넷 관리자만 볼 수 있습니다.");
			return res;
		}
		if (ym == null || !ym.matches("[0-9]{6}")) {
			ym = LocalDate.now().minusMonths(1).format(DateTimeFormatter.ofPattern("yyyyMM"));
		}
		Map<String, Object> p = new HashMap<>();
		p.put("ym", ym);
		try {
			res.put("ym", ym);
			res.put("kpi",      dashMapper.selDashKpi(p));
			res.put("trend",    dashMapper.selDashTrend(p));
			res.put("contType", dashMapper.selDashContType());
			res.put("noUpload", dashMapper.selDashNoUpload(p));
			res.put("contJoin", dashMapper.selDashContJoin());
			res.put("recent",   dashMapper.selDashRecent());
			res.put("now", java.time.LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")));
			res.put("ok", true);
		} catch (Exception ex) {
			log.error(" 위너넷 대시보드 자료 조회 실패 ym=" + ym, ex);
			res.put("ok", false);
			res.put("msg", "자료 조회 중 오류가 발생했습니다.");
		}
		return res;
	}

	/**
	 * 자주 본 WinCheck 실무 Q&A — /dash/wnnQnaTop.do?days=0|90|30 (0 = 전체 기간)
	 *   병원이 실제로 본 기록(TBL_QNA_LOG)만 센다. 위너넷·테스트 병원은 뺀다.
	 */
	@RequestMapping(value = "/wnnQnaTop.do")
	@ResponseBody
	public Map<String, Object> wnnQnaTop(HttpServletRequest request,
			@RequestParam(value = "days", required = false, defaultValue = "0") String days) {

		Map<String, Object> res = new LinkedHashMap<>();
		if (!isWnnHome(request, dashMapper)) {
			res.put("ok", false);
			res.put("msg", "위너넷 관리자만 볼 수 있습니다.");
			return res;
		}
		int d = 0;
		try { d = Integer.parseInt(days.trim()); } catch (Exception ignore) { d = 0; }
		if (d < 0 || d > 3650) d = 0;
		Map<String, Object> p = new HashMap<>();
		p.put("qnaDays", Integer.valueOf(d));
		try {
			res.put("days", d);
			res.put("sum", dashMapper.selDashQnaSum(p));
			res.put("top", dashMapper.selDashQnaTop(p));
			res.put("cat", dashMapper.selDashQnaCat(p));
			res.put("ok", true);
		} catch (Exception ex) {
			log.error(" 위너넷 대시보드 Q&A 조회 실패 days=" + d, ex);
			res.put("ok", false);
			res.put("msg", "Q&A 자료 조회 중 오류가 발생했습니다.");
		}
		return res;
	}
}
