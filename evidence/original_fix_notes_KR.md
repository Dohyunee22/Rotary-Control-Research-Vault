# Accessible Dial — Endpoint Sync Fix (2026-12-10)

## 범위
12월 7일 통합 시연 ZIP `AccessibleDial_Demo_Updated_20261207(2).zip`의 현재 Sender 응용 입력 경로를 대상으로 한 호스트 검증용 수정본. 원본 압축 파일은 변경하지 않았다. 모터/햅틱, LCD, BLE 프로토콜, Receiver, UI 디자인, 참조용 V2 및 기존 WASM 바이너리는 수정하지 않았다. 이전 개발 기록 및 이전 해시 목록은 역사적 근거이며 수정본의 검증 결과로 해석하지 않는다.

## 수정
- `dial_logic.h`: 목표값 관찰, 포화 방향 잔차 삭제, 정지 샘플의 끝단 잔차 유지, 명시적인 sync/profile 재기준화 세대 번호.
- `angle_port.h`: 밝기 모드에서 실제 최신 목표값을 반영하고 재기준화 세대 변경 시 baseline 재설정. 메뉴 모드 기존 감도 유지.
- `AngleReplay.hpp`: 응용 상태의 최신 목표값 및 세대 번호 전달. 출력 미확정 중에도 정상적인 연속 입력 허용, 정상 ACK로 잔차 초기화하지 않음. 링크/조회 대기/복원 중 baseline 재설정. 포화 도달 샘플의 바깥 방향 잔여량 제거.
- `tests/test_endpoint_sync.cpp`: AccessibleApp의 실제 공개 API를 통해 합성 센서 입력 및 가상 BLE ACK 검증.

## 검증
`bash RUN_ENDPOINT_SYNC_TESTS.command` (C++17 host, no board). 12개 끝단/프로파일/방향 조합 및 5개 통합 시나리오. 기존 `RUN_ORIGINAL_UI_TESTS.command`, `receiver/ble_central/tests/test_central.py` 재실행 결과와 원본 재현 결과는 `ENDPOINT_SYNC_TEST_RESULTS.txt` 참고.

## 제한
수정본은 호스트 검증 후보이며 ESP32 타깃 빌드, 실물 센서·BLE 무선·출력·사용자 시험은 수행하지 않았다. 웹/참조 WASM은 이전 빌드로 유지되어 새 수정의 웹 재빌드를 의미하지 않는다. 특허 신규성 및 진보성 입증이 아니다. 실제 GitHub 또는 기기의 상태는 변경하지 않았다.
