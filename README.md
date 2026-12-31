# VGA Shooting Game – FPGA 2-Player

## 1. Project Overview

**Altera DE2 보드로 구현한 VGA 2인 대전 슈팅 게임**

두 플레이어가 조준점을 움직여 과녁을 맞히고, 얻은 점수만큼 상대의 HP바를 깎는 게임입니다.

640×480 VGA 화면을 160×120 프레임버퍼로 구성하고, 블랭킹 구간에 게임 화면을 그려 넣도록 설계했습니다. 객체와 글자는 이미지 파일 없이 좌표 조건식으로 렌더링했습니다.

- **Development Language:** Verilog HDL
- **Board:** Altera DE2 (Cyclone II EP2C35F672C6)
- **Tool:** Quartus II 13.0 SP1
- **Course:** 디지털회로실험, 2023년 1학기
- **Project Type:** 2인 팀 학부 프로젝트
- **Role:** 과녁·점수를 제외한 화면 객체·글자의 디자인 및 로직, 핀 할당

| 대기 화면 | 게임 화면 |
|:---:|:---:|
| ![title](images/title.png) | ![gameplay](images/gameplay.png) |

## 2. Design Specification

| 항목 | 내용 |
|---|---|
| Display | VGA 640×480 |
| Frame Buffer | 160×120, 3-bit RGB (8색) |
| Pixel Clock | 25MHz (50MHz 분주) |
| Player | 2인 |
| Input | 스위치(이동, Reset, Enable), 버튼(사격) |
| Design Method | Verilog HDL, Block Diagram (BDF) |

### Controls

| 기능 | Player 1 (빨강) | Player 2 (파랑) |
|---|---|---|
| 위 | `SW3` | `SW17` |
| 아래 | `SW2` | `SW16` |
| 왼쪽 | `SW1` | `SW15` |
| 오른쪽 | `SW0` | `SW14` |
| 사격 | `KEY3` | `KEY0` |

`SW8`은 Reset(active-low), `SW9`는 게임 시작(Enable)입니다.

## 3. Architecture

```mermaid
flowchart LR
    SYNC[Sync Generator] --> DG[Data Generator]
    SYNC --> AD[Address Decoder]
    DG --> MUX[MUX]
    AD --> MUX
    MUX --> RAM[(Frame Buffer)]
    RAM --> RGB[RGB Out] --> VGA[VGA]
```

모든 동기 회로는 50MHz를 분주한 25MHz 클럭으로 동작합니다.

`Data Generator`와 핀 할당은 팀에서 작성했고, 나머지 모듈은 실습에서 제공받았습니다.

### 3.1 Frame Buffer

화면을 4×4 픽셀 단위로 묶어 160×120 크기로 사용합니다. RAM 주소는 `{y[6:0], x[7:0]}`의 15비트입니다.

### 3.2 Read / Write 분리

| 구간 | RAM 동작 |
|---|---|
| 화면 표시 (`active = 1`) | RAM을 읽어 VGA로 출력 |
| 블랭킹 (`active = 0`) | `Data Generator`가 RAM에 픽셀 데이터 기록 |

## 4. Game Logic

> GIF는 개발 초중반 테스트 영상으로, 최종 기능의 일부만 담겨 있습니다.

### 4.1 Start Screen & Countdown

`Enable` 전에는 `SHOOTING!` 타이틀을 표시하고, 게임을 시작하면 `3 → 2 → 1` 카운트다운을 보여줍니다.

<img src="images/start.gif" width="420" alt="Start screen and countdown">

### 4.2 Aim & Gun

스위치 조합에 따라 조준점이 상하좌우·대각선으로 이동하며, 화면 밖으로 나가지 않도록 이동 범위를 제한했습니다. 조준점 좌표에 따라 총 모양이 3단계로 바뀌고, 사격 시 조준점 색 변화와 총구 화염을 표시합니다.

<img src="images/aim.gif" width="420" alt="Aim and gun movement">

<img src="images/aim.png" width="160" alt="Aim before and during shooting">

<img src="images/gun.png" width="700" alt="Gun shapes and aim regions">

### 4.3 Day & Night Background

카운터 값에 따라 해의 위치가 바뀌고, 밤에는 별이 나타납니다. 구름은 흘러가고 풀은 흔들리도록 좌표를 갱신합니다.

<img src="images/sun.gif" width="420" alt="Sun movement">

<img src="images/background.png" width="700" alt="Day and night design">

### 4.4 Win Screen

16점을 먼저 얻은 플레이어에 따라 `1p win` 또는 `2p win`을 표시합니다.

<img src="images/win.png" width="600" alt="Win screen design">

### 4.5 Target & Score (팀원 담당)

| 과녁 | 동작 | 점수 |
|---|---|:---:|
| 고정 | 맞히면 새 위치에 생성 | 1 |
| 랜덤 이동 | 난수에 따라 이동 방향과 폭 변화 | 2 |
| 수평 이동 | x축 방향으로 계속 이동 | 2 |

조준점과 과녁의 거리로 명중을 판정하고, 난수는 16-bit LCG로 생성합니다. 점수를 얻으면 상대의 HP바가 줄어듭니다.

<img src="images/targets.png" width="500" alt="Targets">

<img src="images/hpbar.png" width="500" alt="HP bar">

## 5. Features & Verification

DE2 보드와 VGA 모니터에 구현했으며, 입력과 시간에 따라 화면이 다음과 같이 변합니다. 시간 값은 25MHz 클럭과 코드의 분주 설정으로 계산한 근사치입니다.

### 5.1 화면 상태

| 상태 | 조건 | 화면 |
|---|---|---|
| 대기 | `Enable` off | `SHOOTING!` 타이틀과 배경 |
| 카운트다운 | `Enable` on 직후 | `3` → `2` → `1`, 각 약 1.2초 |
| 게임 | 카운트다운 종료 | 조준점, 과녁, 총, HP바, 배경 |
| 종료 | 한 플레이어가 16점 도달 | `1p win` / `2p win` |

### 5.2 입력에 따른 변화

| 입력 | 객체 변화 |
|---|---|
| 방향 스위치 1개 | 조준점이 상하좌우로 이동 (초당 약 60칸) |
| 방향 스위치 2개 (예: 위 + 오른쪽) | 대각선 이동 |
| 반대 방향 동시 입력 | 이동하지 않음 |
| 화면 가장자리 도달 | 이동 제한 |
| 조준점 위치 변화 | 총 모양이 상단·중단·하단 3단계로 전환 |
| 사격 버튼 (active-low) | 조준점 일부가 노란색으로 바뀌고 총구 화염 표시 |
| `Reset` | 조준점 중앙 복귀, 점수·구름·배경 초기화 |

두 플레이어의 조준점과 총은 각각 독립적으로 동작합니다.

### 5.3 시간에 따른 변화

게임 중 배경은 약 75초 주기로 순환합니다.

| 구간 | 지속 시간 | 배경 |
|---|---|---|
| 1단계 | 약 24초 | 해가 오른쪽 위에 위치 |
| 2단계 | 약 23초 | 해가 상단 중앙으로 이동 |
| 3단계 (밤) | 약 27초 | 검은 하늘과 별 |

| 객체 | 움직임 |
|---|---|
| 구름 | 약 0.6초마다 한 칸씩 흘러가고, 화면 끝에서 다시 등장 |
| 풀 | 좌우로 흔들림 |
| 별 | 위아래로 진동 |

### 5.4 그리기 우선순위

`if-else` 조건의 순서로 객체의 앞뒤를 정했습니다. 조준점이 가장 앞에, 배경이 가장 뒤에 그려집니다.

## 6. Project Contribution

2인 팀 프로젝트로, `Data Generator`(`data_gen.v`)와 핀 할당을 팀에서 작성했습니다.

**주요 설계 및 구현 내용 (본인 담당)**

- 객체·글자 디자인 및 좌표 기반 렌더링
- 대기 화면, 카운트다운, 승리 화면 구현
- 조준점 이동과 총 움직임, 사격 효과 구현
- 낮·밤 전환과 배경 애니메이션 구현
- DE2 보드 핀 할당

**팀원 담당:** 과녁, 점수와 HP바

## 7. Project Structure

```text
.
├── src/
│   └── data_gen.v
├── constraints/
│   └── pin_assignments.qsf
├── images/
└── README.md
```

| File | Description |
|---|---|
| `src/data_gen.v` | 게임 로직 및 픽셀 데이터 생성 (모듈명 `data_gen2`) |
| `constraints/pin_assignments.qsf` | DE2 핀 할당 |
| `images/` | 발표 자료 이미지, 개발 중 테스트 GIF |

> 팀에서 작성한 코드만 포함했으며, 실습 제공 모듈이 없어 이 저장소만으로는 빌드되지 않습니다.
