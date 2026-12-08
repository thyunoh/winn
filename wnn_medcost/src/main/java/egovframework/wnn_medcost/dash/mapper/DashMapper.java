package egovframework.wnn_medcost.dash.mapper;

import java.util.List;
import java.util.Map;

import org.egovframe.rte.psl.dataaccess.mapper.Mapper;

/**
 * 위너넷 관리자 대시보드 (2026-12-08) — SQL : Dash_SQL.xml
 */
@Mapper("DashMapper")
public interface DashMapper {

	int selIsWnnHosp(String hospCd);

	Map<String, Object> selDashKpi(Map<String, Object> params);

	List<Map<String, Object>> selDashTrend(Map<String, Object> params);

	List<Map<String, Object>> selDashContType();

	List<Map<String, Object>> selDashNoUpload(Map<String, Object> params);

	List<Map<String, Object>> selDashAsq();

	List<Map<String, Object>> selDashContJoin();

	List<Map<String, Object>> selDashRecent();

	/* 자주 본 WinCheck 실무 Q&A — params.qnaDays (0 = 전체) */
	List<Map<String, Object>> selDashQnaTop(Map<String, Object> params);

	List<Map<String, Object>> selDashQnaCat(Map<String, Object> params);

	Map<String, Object> selDashQnaSum(Map<String, Object> params);
}
