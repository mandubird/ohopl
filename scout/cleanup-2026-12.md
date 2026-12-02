# 계절 정리 점검 — 2026년 12월 (겨울)

- 점검일: 2026-12-02 (정기 실행 2번 + 블루 요청으로 이어서 마무리)
- 기준: scout/SPACE_RULES.md 의 '마을 정원'·'정리' 규칙, index.html (작품 목록은 039e158 그대로)
- 이 보고서는 후보만 적어요. 마을에서 빼거나 사이트를 고치지 않았어요. 빼고 들이는 건 블루가 정해요.

## 요약

- **문을 연 가게: 82곳 / 정원 100곳** (빈 가게 제외, 남은 자리 18곳)
  - WORKS 62 · TOOL_WORKS 14 · FAITH_WORKS 4 · HIDDEN_WORKS 2
  - 오호플이 만든 미술관(GALLERY)은 네 목록 밖이라 세지 않았어요(넣으면 83곳).
- **정리 후보: 7곳** (아래 표). 가장 급한 곳은 로키사주 달빛 마을·극락 동자승 클럽·기기검사소.
- **어떻게 확인했나:** 이 대화는 클라우드에서 시작된 정기 작업 세션이라 Claude in Chrome 확장을 쓸 수 없었어요. 대신 웹 페이지 읽기 도구로 82곳의 주소를 한 번씩 열어 첫 화면 글만 읽었어요.
  - 그래서 **휴대폰 폭 화면은 직접 보지 못했어요.** 휴대폰 관련 내용은 작품 페이지에 적힌 글 기준이에요.
  - 3D·자바스크립트로 그리는 작품은 읽기 도구에서 '준비 중'이나 빈 본문으로 보여요. 이건 고장이 아니라 도구의 한계라 후보로 보지 않았어요.
  - itch.io 작품 18곳 중 17곳이 같은 오류(4xx, 코드 미표시)로 열리지 않았어요(One Push만 열림). 한꺼번에 같은 방식으로 실패해 itch.io가 읽기 도구를 막은 것으로 보여요. 이 17곳은 '확인 못 함'으로 두고 후보에 넣지 않았어요.
- **반응·후기 수: 확인 못 함.** Supabase(qvfhqesqjymofstbfkfu.supabase.co)는 작업 환경의 네트워크 허용 목록에 막혀 있고, 브라우저도 없었어요. 게다가 지금 RPC 두 개는 날짜 없이 누적 수만 줘서, '석 달 반응 0'은 누적 0인 작품으로만 가릴 수 있어요.

## 정리 후보 (7곳)

| 이름 | id | 장소 | 이유 | 확인한 화면 상태 | 추천 |
|---|---|---|---|---|---|
| 로키사주 달빛 마을 | rocky | 광장 | 다른 사이트로 넘어감(이름 바뀜) | 주소를 열면 'Rocky 사주 · 2027년 운세·만세력' 운세 서비스 첫 화면. 달빛 마을은 첫 화면 배너에서 /village 로만 연결 | **주소 고치기** (https://www.rockysaju.com/village 가 맞는지 크롬으로 보고 바꾸기) |
| 극락 동자승 클럽 | geungrak | 광장 | 열리지 않음 | 사이트가 4xx 오류를 돌려줌(코드 미표시) | **두고 보기 → 크롬으로 재확인 후 빼기**. 광장 자리라 먼저 볼 것 |
| 기기검사소 | devicecheck | 도구 섬 | 열리지 않음 | 사이트가 4xx 오류를 돌려줌(vercel.app 주소) | **두고 보기 → 크롬으로 재확인 후 빼기** |
| 작은 미술관 | museum | 골목 서쪽 | 이름이 바뀜 | 같은 주소인데 페이지 이름이 '마실', '마실 산책을 준비하고 있어요' 로딩 화면 | **주소 고치기(이름·설명 갱신)** 또는 내용이 바뀌었으면 빼기. 크롬으로 확인 필요 |
| 별별배움 | variouslearn | 도구 섬 | 첫 화면이 로그인 벽 | /start 주소가 로그인·가입·비밀번호 찾기 양식만 보임 | **주소 고치기**(로그인 없이 볼 수 있는 첫 화면이 있으면 그 주소로), 없으면 빼기 |
| 오늘부터 사장님 | onulsajang | 놀이 섬 | 휴대폰에서 제대로 안 됨(작품 페이지에 명시) | 여울 소개 페이지: PC 완전 지원, 휴대폰은 제한 지원(방패 못 씀, 활 조준 어려움) | **두고 보기** (휴대폰에서 '시작조차 안 됨'은 아님) |
| 냉장고 재료로 찾기 | fridge | 도구 섬 | 첫 화면이 바뀜 | 주소를 열면 '건강 집밥 레시피' 목록이 먼저 나오고 냉장고 재료 찾기는 탭 하나 | **주소 고치기**(냉장고 탭으로 바로 가는 주소가 있으면) |

지난 실행에서 먼저 볼 곳으로 꼽았던 나머지 7곳:
- dental(원장님께는 죄송하지만): 열림, 제목 맞음. chatgpt.site 주소는 여전히 살아 있음
- wishtree(소원나무): 열림, 영어판 제목 'The Wishing Tree'
- dontblink(눈싸움): JS·카메라가 필요한 빈 본문. 휴대폰 지원 문구 없음 → 크롬 확인 필요
- fruitzip(후르츠.zip): 열림, 설치 없이 플레이
- cybernetic: 열림, '컴퓨터나 휴대폰 어떤 브라우저에서든' 된다고 적혀 있어 휴대폰 걱정은 줄었음
- kanjigarden·muromachi: itch.io 오류로 확인 못 함
- getdeck: 열림, 로그인 링크는 있지만 벽은 아님

## 확인 못 한 곳 (20곳) — 다음에 크롬으로 볼 것

- itch.io 17곳: bogidadi(광장), beamline, waggle, mongdor, layerade, muromachi, sukibare, jinsei, moonjar, puzzlemaker, hitofude, hadal(큰길), kanjigarden, summit, plinkwell, catblock, restorer
- 읽기 도구가 거부: labchure, illog / robots.txt 오류: wakato

## 다음 점검을 위한 메모

1. 이 정기 작업은 맥북과 연결되지 않은 클라우드 세션으로 돌아요. 맥북이 켜져 있어도 크롬을 쓸 수 없어요. 데스크톱 앱에서 이 정기 작업 설정의 '이 컴퓨터 필요'(Require this computer)를 켜거나, 맥북에서 새로 시작한 대화로 점검을 돌려야 해요.
2. 반응 RPC에 기간 인자(예: since 날짜)를 두면 '한 계절 반응 0'을 바로 가릴 수 있어요.
3. 작업 환경에서 Supabase를 부르려면 claude.ai 설정의 허용 도메인에 qvfhqesqjymofstbfkfu.supabase.co 를 넣어야 해요.

## 작품별 확인 결과 (82곳, 웹 페이지 읽기 기준)

굵은 글씨는 정리 후보예요. '빈 본문'은 자바스크립트로 그리는 앱이라 읽기 도구에 내용이 안 보인 것이고 고장 표시가 아니에요.

| id | 이름 | 장소 | 확인한 상태 |
|---|---|---|---|
| eightbil | 80억 분의 1 | 광장 | 열림 (/en/로 이동, 같은 사이트) |
| bogidadi | 보기다디 Bogidadi | 광장 | 못 읽음 (itch.io 오류) |
| mugunghwa | 무궁화 꽃이 피었습니다 | 놀이 섬 | 열림 (서버 확인 중 화면) |
| photobooth | 딸깍 포토부스 | 광장 | 열림 |
| kimbap | 온라인 김밥운동회 | 광장 | 열림 (준비 중 화면) |
| rocky | 로키사주 달빛 마을 | 광장 | **다른 서비스 첫 화면** (로키 사주 운세, 마을은 /village 배너) |
| geungrak | 극락 동자승 클럽 | 광장 | **오류 (4xx)** |
| smash | 메타버스 철거반 | 광장 | 열림 |
| neuseun | 느슨한 마을 | 큰길 | 열림 (3D는 읽기 도구에서 안 뜸) |
| gyeoljae | 결재사 | 큰길 | 열림 |
| jasu | 자수하세요 | 큰길 | 열림 (내용 적음, JS) |
| gazua | 가즈아법당 | 큰길 | 열림 |
| wizard | 선택받은 마법사 | 놀이 섬 | 열림 |
| sajang | 사장으로 살아남기 | 놀이 섬 | 빈 본문 (JS 앱) |
| domang | 도망 클럽 | 놀이 섬 | 열림 (JS 필요) |
| dental | 원장님께는 죄송하지만 | 놀이 섬 | 열림 (제목 맞음, 3D는 하드웨어 가속 필요) |
| heok | 헉! | 놀이 섬 | 열림 |
| geunimti | 그님티 | 놀이 섬 | 빈 본문 (JS 앱) |
| imongu | 이뭔그 | 놀이 섬 | 열림 |
| warlords | 군웅서바이버 | 놀이 섬 | 열림 |
| beamline | Beamline | 놀이 섬 | 못 읽음 (itch.io 오류) |
| onepush | One Push | 놀이 섬 | 열림 (itch.io, 브라우저 플레이) |
| waggle | Waggle | 놀이 섬 | 못 읽음 (itch.io 오류) |
| cybernetic | Cybernetic | 골목 서쪽 | 열림 (컴퓨터·휴대폰 브라우저라고 적힘) |
| mongdor | 몽돌런 Mongdor Run | 골목 동쪽 | 못 읽음 (itch.io 오류) |
| gonfetti | Gonfetti | 놀이 섬 | 열림 (휴대폰 지원 적힘) |
| layerade | Layerade | 놀이 섬 | 못 읽음 (itch.io 오류) |
| muromachi | 무로마치 순발력 두루마리 | 놀이 섬 | 못 읽음 (itch.io 오류) |
| sukibare | 스키바레 취향 비교 | 놀이 섬 | 못 읽음 (itch.io 오류) |
| jinsei | 진세이 (인생) | 놀이 섬 | 못 읽음 (itch.io 오류) |
| dontblink | Don't Blink Bro 눈싸움 | 놀이 섬 | 빈 본문 (JS·카메라 필요) |
| fruitzip | 후르츠.zip | 놀이 섬 | 열림 |
| sainokawara | 사이노카와라 賽ノ河原 | 놀이 섬 | 열림 |
| moonjar | 달항아리 도깨비 Moon Jar Dokkaebi | 놀이 섬 | 못 읽음 (itch.io 오류) |
| puzzlemaker | 리틀 퍼즐 메이커 Little Puzzle Maker | 놀이 섬 | 못 읽음 (itch.io 오류) |
| hitofude | 한 붓 침묵 Hitofude | 놀이 섬 | 못 읽음 (itch.io 오류) |
| hadal | HADAL 하달 | 큰길 | 못 읽음 (itch.io 오류) |
| onulsajang | 오늘부터 사장님 | 놀이 섬 | 열림 (소개 페이지: 휴대폰 제한 지원 명시) |
| pamun | 파문 — 물결로 연주하는 악기 | 골목 서쪽 | 열림 (폰에서 바로라고 적힘) |
| kanjigarden | 칸지 가든 | 골목 서쪽 | 못 읽음 (itch.io 오류) |
| daebakmap | 대박지도 Daebak Map | 골목 서쪽 | 빈 본문 (JS 앱, 제목 맞음) |
| driplab | DRIP LAB 드립 랩 | 골목 서쪽 | 열림 |
| synfield | SYNFIELD 신필드 | 골목 동쪽 | 열림 (터치 지원 적힘) |
| wishtree | 오리어도록 소원나무 | 골목 동쪽 | 열림 (영어 제목) |
| summit | SUMMIT 서밋 | 골목 동쪽 | 못 읽음 (itch.io 오류) |
| plinkwell | Plinkwell | 골목 서쪽 | 못 읽음 (itch.io 오류) |
| catblock | Cat and Block | 놀이 섬 | 못 읽음 (itch.io 오류) |
| hanjanhae | 한잔해 | 광장 | 열림 (JS 필요) |
| restorer | The Restorer 복원가 | 놀이 섬 | 못 읽음 (itch.io 오류) |
| mangmang | 망망대해 | 놀이 섬 | 열림 (휴대폰 조이스틱 적힘) |
| soundgo | soundgo | 골목 서쪽 | 열림 |
| nolda | 놀다 가 | 골목 서쪽 | 열림 (휴대폰 화면 패드 적힘) |
| museum | 작은 미술관 | 골목 서쪽 | **이름이 '마실'로 바뀜** (같은 주소) |
| mellomi | 마시멜로미 광장 | 골목 서쪽 | 열림 (시험판 v14) |
| julseo | 줄서 · 불구덩이 | 골목 동쪽 | 빈 본문 (JS 앱, 제목 맞음) |
| eunha | 서울 밤하늘 | 골목 동쪽 | 열림 |
| hangang | K-한강 | 골목 동쪽 | 열림 |
| hypeseoul | HypeSeoul | 골목 동쪽 | 열림 |
| lightsout | 오늘은 여기까지 | 골목 동쪽 | 열림 (웹 버전 있음, PC 앱은 선택) |
| bruno | 브루노 사이먼 3D 포트폴리오 | 골목 동쪽 | 열림 (일부 서버 기능 꺼짐) |
| wakato | WAKATO 살아 있는 행성 | 골목 동쪽 | 못 읽음 (robots.txt 오류) |
| haewoo | 해우소 · 속풀이 숲 | 골목 동쪽 | 열림 ('속풀이 숲' 문구는 안 보임) |
| hodadak | 호다닥 | 도구 섬 | 열림 |
| ezpz | EZPZ File | 도구 섬 | 열림 |
| rawmd | raw-md | 도구 섬 | 빈 본문 (JS 앱) |
| labchure | LabChure | 도구 섬 | 못 읽음 (읽기 도구가 거부) |
| getdeck | getdeck | 도구 섬 | 열림 (로그인 벽 없음) |
| triplist | 트립리스트 | 도구 섬 | 열림 |
| fridge | 냉장고 재료로 찾기 | 도구 섬 | 열림 (첫 화면이 레시피 목록, 냉장고 찾기는 탭 하나) |
| devicecheck | 기기검사소 | 도구 섬 | **오류 (4xx)** |
| illog | 일록 | 도구 섬 | 못 읽음 (읽기 도구가 거부) |
| variouslearn | 별별배움 | 도구 섬 | **첫 화면이 로그인·가입 양식뿐** |
| aptinsight | 아파트 인사이트 | 도구 섬 | 빈 본문 (지도 로딩, JS) |
| slatebloc | Slatebloc | 도구 섬 | 열림 |
| myearthtoy | 나의 지구 장난감 My Earth Toy | 도구 섬 | 열림 |
| 3droll | 3DRoll 3D 주사위 | 도구 섬 | 열림 |
| dallyeo | 달려가노라 | 성소 언덕 | 열림 |
| onsuim | 온쉼 | 성소 언덕 | 빈 본문 (3D JS 앱) |
| crossero | 십자가로세로 | 성소 언덕 | 열림 |
| sansa | 산사 | 성소 언덕 | 빈 본문 (JS 앱) |
| camino | 카미노스피어 | 숨은 곳 | 열림 (시제품) |
| ssulo | 썰로세움 | 숨은 곳 | 열림 |

## 하지 않은 것

- 작품 사이트에서 로그인·글쓰기·결제 등 아무 행동도 하지 않았어요(첫 화면 글만 읽음).
- index.html 등 다른 파일은 고치지 않았어요.
