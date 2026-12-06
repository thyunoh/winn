#!/bin/bash
# 톰캣 안전 재시작 (wnn 운영 서버, 2026-12-06)
# 옛 톰캣이 «완전히» 꺼진 것을 확인한 뒤에만 새로 켠다 — 유령 톰캣(포트 없이 살아 있는 옛 JVM) 방지.
# 서버에 /root/tomcat-restart.sh 로 두고 : bash /root/tomcat-restart.sh
# ※ 이 파일은 LF 줄끝이어야 한다(CRLF 면 bash 가 못 읽는다).

CH=/usr/share/tomcat9
PAT='org.apache.catalina.startup.Bootstrap'
running(){ pgrep -f "$PAT"; }

echo "== 1. 지금 도는 톰캣 =="
running || echo "(없음)"

if [ -n "$(running)" ]; then
  echo "== 2. 정상 종료 요청 (최대 30초 기다림) =="
  "$CH/bin/shutdown.sh" >/dev/null 2>&1
  for i in $(seq 1 30); do [ -z "$(running)" ] && break; sleep 1; done
fi

if [ -n "$(running)" ]; then
  echo "== 3. 안 꺼진 톰캣 kill : $(running | paste -sd' ') =="
  kill $(running) 2>/dev/null
  for i in $(seq 1 10); do [ -z "$(running)" ] && break; sleep 1; done
fi

if [ -n "$(running)" ]; then
  echo "== 4. 그래도 남음 → kill -9 : $(running | paste -sd' ') =="
  kill -9 $(running) 2>/dev/null
  sleep 2
fi

if [ -n "$(running)" ]; then
  echo "!! 톰캣이 안 꺼졌습니다 — 새로 켜지 않고 멈춥니다"; running; exit 1
fi
if ss -ltn | grep -qE ':(443|8080|8005|8009) '; then
  echo "!! 포트가 아직 사용 중입니다 — 새로 켜지 않고 멈춥니다"; ss -ltnp | grep -E ':(443|8080|8005|8009) '; exit 1
fi

echo "== 5. 톰캣 켜기 =="
"$CH/bin/startup.sh"

echo "   443 포트가 열릴 때까지 기다림 (최대 120초)..."
for i in $(seq 1 120); do ss -ltn | grep -q ':443 ' && break; sleep 1; done

N=$(running | wc -l)
echo "== 6. 결과 : 톰캣 ${N}개 =="
[ "$N" -gt 0 ] && ps -o pid,lstart,rss,cmd -p "$(running | paste -sd,)" | cut -c1-100

if ! ss -ltn | grep -q ':443 '; then
  echo "!! 443 포트가 안 열렸습니다 — $CH/logs/catalina.out 를 확인하세요"; exit 1
fi
if [ "$N" -ne 1 ]; then
  echo "!! 톰캣이 ${N}개입니다 — 확인이 필요합니다"; exit 1
fi
if ! ps -o args= -p "$(running)" | grep -q 'wnn.mail.config'; then
  echo "!! 실행 옵션(-Xmx2048m, wnn.mail.config 등)이 빠져 있습니다 — setenv.sh 확인"
fi
echo "정상 — 톰캣 1개, 443 열림"
