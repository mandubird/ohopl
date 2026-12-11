# 오호플 개발 기록

날짜별로 무엇을 왜 바꿨는지 적어요. 다른 Claude 창이나 다른 도구에서도 이 파일과 CLAUDE.md만 보면 이어갈 수 있게 하는 게 목적이에요. (Vercel 배포에서는 제외: .vercelignore)

## 2026-12-12
- **섬 큐레이션 제안서** `scout/curation-2026-12-12.md` 추가 (브랜치 `curation/2026-12-12`).
  - 기존 87개를 4기준(깊이·만듦새·혼자서도 성립·할 얘기)으로 판정: 남김 28 · 남김 후보 8 · 보류 20 · 뺌 후보 24 · 뺌(고장) 2 · 만두 작품 5.
  - 칸별 대표작 제안: 심심할 때 Beamline / 배울 때 나의 지구 장난감 / 쉴 때 오늘은 여기까지 / 일할 때 호다닥 / 만들 때 파문(임시) / 같이 놀 때 Gonfetti / 시즌(겨울·성탄·신년) Snowed In!
  - 새 후보: Dragonsweeper, enclose.horse, Metazooa, Tiny Worlds Under Glass, Snowed In! 등. 새 발견처: HN Arcade, Thinky Games, itch 폰 브라우저 필터, 게임잼(Confounding Calendar·GameDev.tv Holiday Jam), GeekNews Show GN.
  - 고장 발견: 프리즘(itch 404), WAKATO(접속 안 됨), 먹을지도(matnaji.com으로 이동). 기기검사소는 다시 열림.
  - **라이브 사이트(index.html)는 바꾸지 않음.** 섬 반영은 만두 결정 후.
- CLAUDE.md, DEVLOG.md 새로 만듦. 둘 다 .vercelignore에 추가해 ohopl.com에 공개되지 않게 함.
