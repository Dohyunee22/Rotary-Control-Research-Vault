# Accessible Dial — Integrated Research R3 (2026-12-10)

## 통합 범위
12월 7일 원본을 보존한 12월 10일 EndpointSync 수정본 전체에 R1/R2 연구 원본과 하나의 공통 호스트 재생·분석 파이프라인을 추가했다. 이번 변경으로 기존 앱, 펌웨어, 웹 UI, README, 기존 테스트 파일을 추가 수정하지 않았다. 기존 웹/WASM은 별도 frozen reference이며 R3 연구 기능을 포함하지 않는다. 연구는 가상 조명 목표값 시뮬레이션에 한정한다. 기존 패키지의 하드웨어 관련 자료는 과거 보존 자료로만 포함되며 이번 연구 실행 대상으로 사용하지 않는다.

- `research/rotary_consensus/`: R1 원본 (집합 기반 입력 추정).
- `research/qintent/`: R2 원본 (복소수 밀도 행렬, 결맞음/제거 대조군).
- `research/integrated/replay.cpp`: 실제 기존 C++ 앱을 호스트로 컴파일하고 합성 입력과 가상 수신기 상태를 CSV로 기록.
- `research/integrated/analyze.py`: 동일 CSV에서 두 연구 모델을 동시 분석하고 가상의 공동 정책 산출. 기존 앱에는 명령을 반환하지 않는다.
- `RUN_INTEGRATED_RESEARCH.command`: 공통 재생, 연구 시험, 기존 UI/수신기 시험, 전후 무결성 확인. 결과는 별도 임시 디렉터리.
- `research/integrated/results/`: 실행 결과 원본.

## 공동 정책 (실험 가설)
유효한 가상 밝기 편집 문맥에서 R1 후보 목표값이 단일 값으로 합의되고 R2 분류가 미세/빠른 회전이며 최대 확률이 0.8 이상인 경우에만 독립 가상 목표값을 갱신한다. 그 외 보류한다. 문맥 진입 시 기준 목표값을 복사하고 잔여량 0으로 시작한다. 기준 목표값을 매 샘플 강제로 동기화하지 않으며, 유효 문맥 종료 시 연구 상태 폐기. 실제 사용자 의도, 보정 정확도, 최적 임계값, 안전성 증명은 아니다. Python 모델은 실제 펌웨어 실행 경로와 연결되지 않는다.

## 결과
- 18개 합성 시나리오 (초기 밝기 0/50/100 × 단계 1/10/25 × 입력 방향 2), 5778행. 유효 밝기 편집 2700행; R1 318 COMMIT, 40 AMBIGUOUS, 0 fault; R2 2682 분류, 결맞음 대조군과 18개 예측 차이. 가상 목표 변경 312회, 보류 1246행, 기존 목표값과 불일치 56행. 불일치는 개선 또는 실패의 증거가 아니며 참 의도 레이블이 없다. 108개 인위적 관찰 예외 포착. 입력 CSV 불변 및 연구 전후 18개 재생 CSV 동일. 일부 invalid/gap/reconnect 사건은 밝기 편집 종료 이후에 발생했으므로 R1/R2 공동 정책의 재연결 성능을 검증한 것은 아니다. 그 조건은 기존 endpoint 시험에서 별도 검증.
- R1 12개 시험 그룹, 축소 모델 5184개, 참 상태 포함 12000개. R2 3개 유니터리 및 2000개 밀도 행렬 갱신 검증.
- EndpointSync 17/17, 기존 UI host/SIL 16페이지·89라벨·193 렌더러 비교·260 RGB565 프레임·기존 reference 20000 가상 이벤트, 수신기 스텁 9/9. 새 WASM 또는 대상 장치 시험 아님. 전체 기존 release checks 중 offline_haptic_review는 이번에 실행하지 않았다.
- SHA-256 기준 파일 전후 일치. GitHub, 공개 README, 배포 사이트 변경 없음. 특허 신규성/양자 우위/실물 성능 미입증.

## 재현 (Mac/Linux, Python3, C++17, Node.js 및 기존 host test 의존성)
`bash RUN_INTEGRATED_RESEARCH.command`
`FULL_REGRESSION=0 bash RUN_INTEGRATED_RESEARCH.command`는 UI 및 수신기 시험 생략. 결과 디렉터리는 마지막에 출력된다. 기존 `RELEASE_SHA256.txt` 및 추가 `RESEARCH_SHA256.txt`로 검증한다. 원본 파일은 별도 백업으로 보관하고, 이번 통합은 비공개 연구용으로만 사용한다. 공동개발 코드 공개/재배포 권리는 별도 확인 필요.
