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

### 2026-12-12 (2) 발굴 노하우 정리
- ChatGPT 공유 대화('매일 오전 9시 오호플 작품 발굴', 11/22~24 보고 3번)의 추천 23개와 보류 목록을 우리 판정표와 맞춤. 새 작품은 클라우드 브라우저로 열어 보거나 설명을 읽고 판정.
  - 새로 건진 남김 후보: Mazehold(같이 놀 때), DigiBonk(심심할 때), Tango(심심할 때), 何人何脚(심심할 때).
  - 죽음: Prism(11/23 1위, 404). 도박 연상으로 뺌 후보: Cherry Matgo.
  - 교훈: ChatGPT 채점에 '깊이'가 없고 전부 '플레이 미검증'이었음.
- `scout/PLAYBOOK.md` 추가: 발굴처 등급, 테스트 순서, 10점 채점, 떨어뜨리는 신호, 주기.
- `scout/candidates.csv` 추가: 지금까지 본 후보 전부(124줄), 발견처·확인 방법·판정·근거.
- `CLAUDE.md`가 두 파일을 가리키게 고침. index.html·main은 그대로.

### 2026-12-12 (3) 섬 미리보기 (브랜치 `curation/2026-12-12`, main 그대로)
- 만두 OK(👍)로 구성안을 index.html에 반영. 미리보기: https://ohopl-git-curation-2026-12-12-daniel-kims-projects-88cea75e.vercel.app/ (Vercel 보호: 오호플 프로젝트 주인 팀 계정으로 로그인해야 열림. mandubird@gmail.com Vercel 계정은 '접근 요청' 화면이 뜸)
- 큰길 보기 맨 위 '이럴 때 오호플'(MOODS)을 숨기고 **칸별 섬(KANS)** 카드로 바꿈: 겨울 시즌·심심할 때·배울 때·쉴 때·일할 때·만들 때·같이 놀 때. 칸마다 대표작 1개 + 픽. 데이터는 index.html의 `const KANS`.
- 분수 광장 포털 4개를 **겨울 시즌 광장**으로: Snowed In!(새), 서울 밤하늘, 오리어도록 소원나무, 한잔해. 원래 포털이던 80억 분의 1 → 큰길(빈 가게 자리), 보기다디 → 동쪽 골목, 딸깍 포토부스 → 서쪽 골목. 시즌이 끝나면(1월 중순) 다시 바꿀 것.
- 새 작품 9개(`isNew:true`, '새로 들어옴' 배지): 놀이 섬 Mazehold·DigiBonk·Tango·何人何脚·Dragonsweeper(빈 가게 4칸 + 프리즘 자리), 서쪽 골목 enclose.horse, 동쪽 골목 Metazooa·Tiny Worlds Under Glass, 광장 Snowed In!.
- 프리즘(404) → PAST_WORKS(지난 가게).
- 확인한 것: 데이터 문법, 칸 id 전부 존재, SEO 빌드(새 /w/ 페이지 생성), 놀이 섬 35칸 꽉 참, 골목 13·13(시뮬레이션상 18칸까지 들어감), Vercel 배포 성공. 못 한 것: 화면 직접 보기(미리보기 로그인 벽), 폰 실기기, 뺌 후보 정리(만두 결정 전이라 그대로 둠).

### 2026-12-12 (4) 실제 사이트 반영 + 촬영 아이디어 문서
- 만두가 미리보기를 보고 "저대로 반영하자" → `curation/2026-12-12`를 main에 그대로 합침(빨리 감기). 합치기 전 만두 크롬(Vercel 로그인)으로 미리보기 확인: 3D 마을·겨울 광장 포털, 큰길 보기의 '오늘 뭐 하지?' 칸 카드 7개, 새 작품 카드·'새로 들어옴' 배지, '마을에서 찾기'로 놀이 섬 탱고 가게까지 이동, 콘솔 경고 없음.
- `scout/OHOAJAE_IDEAS.md` 추가: 오호아재 촬영 후보 표(첫 1초 훅, 쇼츠에 맞는 이유, 시리즈, 찍음 여부). `CLAUDE.md`, `scout/PLAYBOOK.md`(8장)에서 연결.

### 2026-12-12 (5) 오호아재 5화 「심심할 때」 섬 정복 계획
- 만두가 5화 계획에 👍: 섬 정복 시리즈 1편, 「심심할 때」 칸. Beamline(대표작, 힌트 없이 레벨 30) · Dragonsweeper(첫 플레이) · enclose.horse(오늘의 문제 한 번 제출). 주말 촬영.
- 촬영 큐카드(Claude 아티팩트, 4화와 같은 형식): https://claude.ai/artifact/VcuuPPczfCG9bEeVRzbGBF
- 세 게임을 직접 열어 규칙 확인 후 멘트 작성(내용은 `scout/OHOAJAE_IDEAS.md` '섬 정복 시리즈'). 작품 페이지 /w/beamline/, /w/dragonsweeper/, /w/enclose/ 실제 사이트에 있음 확인.
- 사이트 코드(index.html)는 바꾸지 않음.

### 2026-12-12 (6) 한능검 낱말퍼즐 미리보기 (브랜치 `hanneung-puzzle`, main 그대로)
- 만두 "한능검 퍼즐 만들고" → 와디즈 벤치마킹 3차(mandu-plans `plans/wadiz-benchmark/2026-12-12-round3.md`)에서 추천한 시험 퍼즐 첫 시험. 오호플 '배울 때' 칸에 두는 오호플 자체 작품.
- 새 페이지 `hanneung/index.html` (주소 /hanneung/): 7×9 가로세로 낱말퍼즐 10문제(가로 5, 세로 5). 강감찬·동의보감·의자왕·진흥왕·흥선대원군·팔만대장경·경국대전·균역법·광해군·대동법. 시대 표시, 초성 힌트, 정답 보기, 맞히면 한 줄 해설, 진행은 브라우저(localStorage)에만 저장, 공유 버튼.
- 문제·해설은 직접 씀(기출 문장 옮기지 않음, 사실만). 82회 일정(2027-02-13 심화만, 접수 1/12~1/19, 발표 2/26, 2027년 5회)은 고시위크 2026-10-30 기사 기준, 공식 사이트 확인 안내 붙임.
- SEO: 제목·설명에 '한능검 82회', 시대별, FAQ 4개(FAQPage), BreadcrumbList. `tools/build-seo.mjs` 사이트맵에 /hanneung/ 추가.
- 확인: JSON-LD 문법, 스크립트 문법, jsdom으로 10문제 풀기·오답·초성 힌트 동작, 폭 500px 브라우저에서 화면·정답 입력 확인(판이 입력창에 가려져 판 최대 폭 340px로 줄임). Vercel 배포 성공. 미리보기: https://ohopl-git-hanneung-puzzle-daniel-kims-projects-88cea75e.vercel.app/hanneung/ (Vercel 로그인 필요, 만두 크롬). 못 한 것: 실제 폰, 홈(index.html) 섬에 연결(만두 OK 후).
