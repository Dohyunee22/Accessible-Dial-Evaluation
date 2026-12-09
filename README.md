# Accessible Dial | 임베디드 시스템 실험 2조

**회전 HMI 기반 분산 임베디드 제어 시스템**
아주대학교 전자공학과 · 김도현 / 윤태건
교과목 평가용 비공개 스냅샷 · 2026-12-09 정리

## 평가 자료 바로가기

| 자료 | 위치 |
|---|---|
| 결과보고서 | [PDF](submission/2%EC%A1%B0-%EA%B2%B0%EA%B3%BC%EB%B3%B4%EA%B3%A0-Accessible%20Dial.pdf) |
| 기술 발표자료 | [PPTX](submission/Technical_Seminar.pptx) |
| 시스템 구조 및 구현 범위 | [기술 개요](docs/ARCHITECTURE_KR.md) |
| Sender ESP32-S3 | [firmware](firmware/) |
| Receiver ESP32 | [BLE central](receiver/ble_central/) |
| 검증 결과 | [시험 로그](validation/) · [검증 범위](docs/VALIDATION_KR.md) |
| 팀 기여 | [CONTRIBUTIONS](CONTRIBUTIONS.md) |
| SIL | [브라우저 시연](https://accessible-dial-white.netlify.app/) · [보관 버전](original_web/) |

## 검토 순서

1. 결과보고서와 발표자료로 요구사항 및 설계 결과 확인.
2. 기술 개요와 펌웨어에서 상태 머신, GATT 조회 및 출력 확인 구조 검토.
3. validation의 원본 시험 로그와 시험 코드를 대조. 실물과 모의 검증 범위 구분.
4. SIL 시연은 가상 장치로 동작하며 실물 장치에 연결하지 않음.

## 버전 및 권한

- 원본: 2026-12-07 보관 BLE 통합 ZIP에서 필요한 파일만 변경 없이 추출. 기존 저장소의 Git 이력, 증빙 브랜치, 개인 대화 및 특허 검토 자료는 포함하지 않음.
- 원본 ZIP SHA-256: `fe0ca9849f24d846f9007b79635a376151939b11474df5e8cd12776694e71ee8`.
- 실제 모터/FOC 구동은 공유 BLE 기준본 범위 밖. 팀원의 이후 햅틱/속도 개선 결과는 이 스냅샷에서 확인되지 않았으며 필요시 별도 제출.
- 기존 PPT/PDF의 원래 GitHub 링크는 개인 개발 저장소를 가리킬 수 있음. 평가용 소스는 이 저장소를 기준으로 검토.
- AI 보조 개발을 활용했으며 기여 표기는 팀 개발 과정에서 보고된 분담 기준임.
- 수업 평가용 제공이며 별도의 공개 재배포 또는 권리 양도 허락을 의미하지 않음. 기존 제3자 라이선스 및 공동개발 권리 유지.

## 재현 방법 (소프트웨어만)

- 선택된 호스트/SIL 시험: `bash run_host_review.sh` (C++17, Python 3, Node.js).
- 보관 SIL 로컬 시연: `python3 -m http.server 8000 --bind 127.0.0.1 --directory original_web/site` 후 `http://127.0.0.1:8000` 접속.
- PlatformIO 컴파일만: `pio run -d firmware -e dial_s3_ble` 및 `pio run -d receiver/ble_central -e kepler_ble_central`. 이 스냅샷에서 타깃 재컴파일은 수행하지 않았다.
- `receiver/Receiver_v5/include/`, `receiver/exact_output/src/protocol.h` 및 시험용 stubs는 BLE 코드가 참조하는 의존 파일이다. 이전 MQTT/별도 Receiver 전체 프로젝트를 추가한 것이 아니다.
- [원본 BLE 릴리스 범위](docs/BLE_RELEASE_SCOPE_KR.md)는 당시 보관본 전체에 대한 기록이다. 문서의 전체 ZIP 전용 스크립트는 평가용 선별본에 포함하지 않았다.
- 이 저장소에서 새로 재실행한 시험 로그: [EVALUATION_HOST_RETEST.txt](validation/EVALUATION_HOST_RETEST.txt).
