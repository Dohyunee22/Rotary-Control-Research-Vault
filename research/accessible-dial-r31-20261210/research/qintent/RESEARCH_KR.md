# Q-Intent R2 — Frozen-baseline shadow research

2026-12-10. 비공개 연구 후보. 양자 컴퓨터 실행 및 특허 신규성 증명 아님.

## 기준 및 격리
- 원본: AccessibleDial_Demo_Updated_20261207(2).zip, SHA-256 `258336028ddebe3d2e2cf410c34c5f60dc707eba63e666bada698c8c9d7b04e2`.
- 원본 ZIP 별도 필요(재배포하지 않음). SHA-256 불일치 시 중단. 원본 내부 RELEASE_SHA256.txt 검증. 원본은 임시 디렉터리에서 읽고 호스트 테스트만 수행.
- 12월 10일 endpoint sync 수정본은 다음 비교 단계의 기준으로 남김. 현재 R2는 12월 7일 원본을 직접 컴파일해 재생함. 12월 7일 버전은 알려진 경계값 통합 오류가 있어 완전 무결한 버전으로 주장하지 않음.
- 원래 AccessibleApp.cpp에 어떠한 수정도 없음. C++ 재생 실행기가 합성 입력을 전달하고 복사된 snapshot의 일부 필드를 CSV에 기록. Python은 재생 종료 후 CSV만 읽으며 원본 앱에 메시지를 보내지 않음. 읽기 전용 방식의 아키텍처이며 운영체제 차원의 악성코드 샌드박스를 구현한 것은 아님.
- LED/모터/BLE 실제 장치 연결·업로드, 네트워크, 기존 Git 저장소 수정은 없음.

## 연구 모델
네 가지 상태는 정지, 미세 회전, 빠른 회전, 반복 방향 전환의 합성 움직임 클래스이며 실제 사람의 의도나 메뉴 선택이 아님. 4×4 복소수 밀도 행렬 rho, 초기 rho=I/4. 방향에 따라 위상을 부여한 세 개의 Givens 회전을 곱하여 U를 구성한다. 이 매개변수들은 수동 설정된 실험 가설이다.

1. X=U rho U† (unitary).
2. Y=c X+(1-c) diag(X), c=0.7 (dephasing, CPTP).
3. L=diag(sqrt(l_i)), l_i>0 (관측에 따른 likelihood). rho'=LYL† / tr(LYL†) (조건부 정규화된 업데이트; 일반적으로 선형 CPTP 채널은 아님).
4. p_i=rho'[i,i]. 최대 확률과 분류 비교만 산출, 출력 제어 없음.

U가 unitary이고 dephasing이 CPTP이며 L이 양의 대각행렬이므로, 초기 PSD 상태에서 단계마다 PSD, Hermiticity, trace 1이 보존된다(정확 연산 가정). c=0인 대조군은 매 단계 coherence를 제거해 같은 관측 모형의 고전 확률 전이와 비교한다. 완전한 최적화 HMM 또는 Bayesian benchmark는 아님.

## 검증
- 동일 원본 호스트 재생 6000행 반복 비교. 관찰 모듈 실행 전후 다시 재생한 CSV가 byte-exact 동일. 전체 Snapshot 바이트, 실시간 CPU 간섭, 모든 가능한 입력의 등가성을 증명하는 검사는 아님.
- 3개 U의 unitarity, 무작위 2000회 갱신에서 trace, Hermiticity, 모든 15개 principal minor 검사.
- 래핑, 무효 입력, 재기준화, 공백, 중복 시간, 반바퀴 모호성 시험. 잘못된 coherence 설정을 별도 관찰 인스턴스에 60회 주입해 예외 검출. 이 시험은 오프라인 예외 검출이며 임베디드 watchdog이나 실행 중 장애 격리를 검증하지 않음.
- 합성 분류 5902개 유효 샘플: coherent 5530/5902, dephased 5496/5902. 98개 미분류. 레이블 생성 규칙과 likelihood가 유사하고 입력이 연속적으로 상관되어 있어 일반화/통계적 유의성/양자 우위 주장 불가. 78개 예측 차이.
- 기존 UI 호스트/SIL 스크립트를 별도로 재실행하여 통과. results/original_ui_test.txt 참조. 일부 시험은 기존 reference WASM의 가상 이벤트이며 신규 WASM이 아님.

## 실행
`bash RUN_RESEARCH.command '/path/to/AccessibleDial_Demo_Updated_20261207(2).zip'`
Mac 또는 Linux에 Python 3, C++17 컴파일러, unzip, shasum 필요. `FULL_REGRESSION=1`을 앞에 붙이면 기존 UI/SIL 회귀도 실행(Node.js 등 기존 시험 의존성 필요). 기본 실행은 원본 재생 및 양자 모델 시험만 수행. results의 새 시험 출력은 덮어씀. 원본 ZIP 및 공개 저장소는 변경하지 않음.

## 다음 단계 조건
R2는 제어권한 0인 오프라인 관찰기. 12월 10일 수정본과 별도 비교, 동등 조건의 학습/평가 분리 및 독립 HMM 비교, 노이즈와 오차 분포 검증, 지연/메모리 계측, 동의 받은 사용자 데이터 등 없이는 실제 의도 추론 성능을 주장하지 않음. 기존 공개 README와 기존 펌웨어에 병합하지 않음. 독창성, 특허 가능성, 실제 양자 가속은 미검증.
