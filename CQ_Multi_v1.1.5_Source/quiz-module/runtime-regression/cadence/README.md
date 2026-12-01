# 퀴즈 캡처 주기 시뮬레이션

녹화된 퀴즈 105화면(`../fixtures/video`)을 휴대폰과 비슷한 캡처 주기로 다시 재생해 실제 `QuizVision`·`QuizEvidence`·`QuizGate`·`QuizIntegration`을 그대로 통과시키고, 정답 입력까지 걸린 시간을 잽니다. 처리 지연은 120~300ms로 가정합니다. 실제 기기 측정이 아니라 방향을 비교하기 위한 데스크톱 모델입니다.

모드 이름: `capO`/`capN` = 1.2.0 캡처 주기(판독 뒤 300ms + 350ms 주기 틱)/1.2.1 빠른 퀴즈 캡처(판독 뒤 100ms, 350ms 간격에 정확히 깨움). `tapO`/`tapN` = 1.2.0 답 입력 대기 200~800ms(600ms 최신성 초과 시 실패)/1.2.1 60~180ms 대기와 다음 최신 화면 대기.

```sh
cd quiz-module && python3 build.py   # build/core, build/integration 생성
javac -cp build/core:build/integration -d build/sim runtime-regression/cadence/QuizCadenceSim.java
java -cp build/sim:build/core:build/integration QuizCadenceSim runtime-regression/fixtures/video capO-tapO 200
java -cp build/sim:build/core:build/integration QuizCadenceSim runtime-regression/fixtures/video capN-tapN 200
```

2026-12-01 결과(각 200회, 20초 안에 답하지 못한 경우는 미응답):

| 모드 | 20초 안 정답 | 오답 | 중앙값 | 평균 | 상위 90% | 실패한 입력 |
|---|---|---|---|---|---|---|
| capO-tapO (1.2.0) | 58 | 0 | 8.1초 | 8.1초 | 11.8초 | 246 |
| capO-tapN | 85 | 0 | 5.1초 | 6.3초 | 11.4초 | 0 |
| capN-tapO | 142 | 0 | 5.1초 | 4.7초 | 6.6초 | 89 |
| capN-tapN (1.2.1) | 174 | 0 | 2.9초 | 3.3초 | 5.1초 | 0 |
