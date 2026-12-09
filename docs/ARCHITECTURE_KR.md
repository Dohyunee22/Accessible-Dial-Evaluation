# 시스템 아키텍처 및 기술 개요

```mermaid
flowchart LR
 A[회전 입력] --> B[Sender 입력 어댑터 및 이벤트 큐]
 B --> C[C++ 상태 머신]
 C --> D[LCD 스냅샷]
 C --> E[BLE GATT Server]
 F[Receiver GATT Client] -->|상태 조회| E
 E -->|목표값 응답| F
 F --> G[PWM 적용 및 논리 Readback]
 G -->|검증 성공| F
 F -->|세션 및 요청 ID ACK| E
 G --> H[RGB 출력]
 F --> I[Matrix 및 Buzzer]
 J[CdS 상대 ADC] --> F
```

- 최종 보관 경로는 독립형 BLE이며 MQTT/Node-RED는 이전 참조 경로다. GATT 거래는 Receiver가 시작한다.
- Sender: ESP32-S3, C++ 상태 머신, 고정 큐 32개(비샘플 29개), LCD 스냅샷.
- Receiver: ESP32, BLE 세션, PWM, Matrix, Buzzer, CdS 상대 ADC.
- 요청값과 적용값을 분리한다. Receiver가 apply 및 readback 일치 시 ACK를 전송하고 Sender가 세션/요청 ID/목표값을 확인한다. PWM readback은 실제 광량 측정이 아니다.
- 회전·정지 기반 UI, 연속 밝기 0–100%, 16개 화면/89개 메뉴 라벨, 추천/사용자 승인, 음향 정책.
- LCD: 두 RGB565 스트립(240×16), 변경 타일 묶음 전송, 동일 프레임 전송 억제.
- SIL: C++ 공통 로직의 WASM 컴파일, 가상 회전·Receiver·센서·ACK 및 장애 주입. 실제 장치와 연결되지 않는다.

## 관련 코드

| 기능 | 파일 |
|---|---|
| 상태 관리 | `firmware/HapticKnobAutoTune/AccessibleRuntime.hpp` |
| 입력 처리 | `firmware/HapticKnobAutoTune/src/accessible_kit/angle_input.h`, `dial_logic.h` |
| UI | `firmware/HapticKnobAutoTune/src/accessible_kit/white_ui_core.h` |
| LCD | `firmware/HapticKnobAutoTune/BufferedLCDPanel.h` |
| BLE | `firmware/HapticKnobAutoTune/BleRadio.h`, `BleWire.h`, `BleAppCommands.hpp` |
| 출력 및 세션 | `receiver/ble_central/src/session.h`, `board.h` |
| SIL | `original_web/source/bridge.cpp`, `source/include/` |

회전각의 물리적 감지·제어 및 모터 햅틱은 팀원 담당 영역으로, 이 BLE 기준본의 응용 입력 처리와 구분한다.
