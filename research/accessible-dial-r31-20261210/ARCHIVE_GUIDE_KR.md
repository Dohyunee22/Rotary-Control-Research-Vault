# Accessible Dial R3.1 | 비공개 연구 아카이브

2026-12-10. 기존 통합판 전체가 아닌 연구 부분의 선택적 보존본이다. 기존 공개 포트폴리오 및 README를 변경하지 않는다. 기존 공동개발 펌웨어, 웹 디자인, R1 baseline 복제 헤더, 실제 장치 연결 스크립트는 포함하지 않는다. 연구 코드 및 기록의 보존/재배포 권리와 인간 발명자·공동기여 범위는 별도 확인해야 한다. AI 보조 개발 결과이며 신규성, 양자 우위, 실물 성능은 입증되지 않았다.

## 시작
- `AccessibleDial_R31_Engineering_Guide_KR.md`: 전자공학 전공자용 해설.
- `R31_VALIDATION_KR.md`: R3.1 수학 모델, 시험 결과, 한계.
- `research/rotary_consensus/src/consensus.py`: R1 순변위 기반 상태 집합 추정.
- `research/qintent/src/qintent.py`: R2 복소수 밀도 행렬 연산.
- `research/r31/models.py`: 경로 불확실성, 시간 정규화, 가상 정책.
- `research/r31/results/`: 기존 통합판의 합성 호스트 시험 결과(이 아카이브에서 전부 다시 실행한 결과는 아님).

`bash RUN_MODEL_TESTS.command`는 Python 단위 시험(R1/R2/R3.1)만 독립 재현한다. 원래 통합 검증 및 C++ replay 재현은 기존 전체 ZIP `AccessibleDial_R31_With_Guide.zip`의 `RUN_R31_RESEARCH.command`를 사용해야 한다. 여기 있는 replay.cpp와 analyze.py는 연구 기록 및 원본 통합판에서의 비교 재현 목적이다. 원래 문서에서 언급하는 일부 파일은 선택적 보존 범위 밖이다. `SOURCE_EXTRACT_SHA256.txt`는 통합 ZIP에서 추출한 파일의 해시다.

## 결과의 범위
기존 호스트 기록: R3.1 신규 단위 시험 16개 통과, 18개 재생 시나리오, 90개 오류 주입 및 복구, 90개 연구 문맥 중 48개 격리. 양자 점수 유무의 가상 목표값 차이 0건. 합성 시험이므로 사용자 의도 정확도·양자 가속·실시간 장치 안정성은 주장하지 않는다. 새 연구는 기존 제어로 명령을 보내지 않는 오프라인 모델이다.
