# 계절 정리 점검 — 2026년 12월 (겨울)

- 점검일: 2026-12-02 (정기 작업, 자동 실행)
- 기준: scout/SPACE_RULES.md 의 '마을 정원'·'정리' 규칙, index.html (커밋 039e158)
- **다시 실행 (2026-12-02, 수동 실행):** 맥북이 꺼져 있어 15:37 정기 실행을 건너뛰었다는 메모와 함께 다시 돌렸어요. 하지만 이번에도 같은 클라우드 세션으로 실행돼 Claude in Chrome 확장 도구가 보이지 않았어요(도구 검색 두 번 모두 없음). 맥북을 켜 둔 것과 상관없이, 이 정기 작업이 컴퓨터를 쓰는 방식으로 돌지 않았어요. index.html 은 첫 실행 이후 바뀌지 않아(main 9695a48, 작품 목록은 039e158 그대로) 아래 숫자와 목록은 그대로예요.
- 이 보고서는 후보만 적어요. 마을에서 빼거나 사이트를 고치지 않았어요. 빼고 들이는 건 블루가 정해요.

## 요약

- **문을 연 가게: 82곳 / 정원 100곳** (빈 가게 제외, 남은 자리 18곳)
  - WORKS 62 · TOOL_WORKS 14 · FAITH_WORKS 4 · HIDDEN_WORKS 2
  - 오호플이 직접 만든 미술관(GALLERY, 큰길 끝)은 네 목록 밖이라 세지 않았어요. 넣으면 83곳(사이트 구조화 데이터의 '83개 작품'과 같음).
  - 빈 가게: 큰길 1 · 놀이 섬 2 · 도구 섬 3 (모두 제외)
- **이번 점검은 화면 확인과 반응 데이터 확인을 둘 다 하지 못했어요.**
  - Claude in Chrome 확장: 이번 실행에는 확장 도구가 아예 연결돼 있지 않았어요(도구 검색에서 찾지 못함). 이번 실행은 클라우드에서 돌았고 블루의 컴퓨터에 닿지 못했어요.
  - Supabase 반응 RPC: 브라우저가 없어 브라우저에서 부르지 못했고, 작업 환경에서 한 번 시도한 요청도 네트워크 허용 목록에 막혔어요(qvfhqesqjymofstbfkfu.supabase.co, 프록시 403).
- **확정된 정리 후보: 0곳.** 82곳 모두 '확인하지 못함'으로 분류했어요.
- 대신 저장소 기록(작품 설명·알아둘 점·주소)만으로 **먼저 확인할 곳 10곳**을 아래에 골라 두었어요. 이 목록은 정리 후보가 아니라 다음 확인 순서예요.

## 확인하지 못한 이유와 다음 실행을 위한 메모

0. 다시 실행해도 같은 결과였어요. 이 작업은 블루의 컴퓨터에서 돌지 않고, 컴퓨터와 연결되지 않은 이 클라우드 세션으로 이어서 실행돼요. 맥북을 켜 두는 것만으로는 해결되지 않아요. Claude 데스크톱 앱에서 이 정기 작업 설정의 '이 컴퓨터 필요'(Require this computer)를 켜거나, 맥북의 Cowork 대화에서 점검을 직접 실행해야 해요.
1. 브라우저: 이번 정기 작업은 컴퓨터 없이 클라우드에서 실행돼 Claude in Chrome 확장을 쓸 수 없었어요. 정리 점검은 '이 컴퓨터 필요'로 돌거나, 블루가 컴퓨터를 켜 둔 상태에서 다시 실행해야 해요. 지난 여울 보고서(11-25)처럼 확장에 브라우저가 2개 연결돼 있으면 고르는 확인에서 멈추니, 쓸 브라우저를 하나로 정리해 두면 좋아요.
2. 반응 데이터: `ohopl_reaction_counts`·`ohopl_comment_counts` 는 index.html 에서 인자 없이(`{}`) 불러 작품별 **전체 누적** 수(work_id, kind, n)만 받아요. 날짜 인자가 없어서, 불러도 규칙의 '한 계절(석 달) 반응·후기 0'은 바로 가릴 수 없어요. 다음 계절 전에 기간을 받는 RPC(예: since 날짜)를 하나 두거나, Supabase 대시보드에서 `ohopl_reactions`·후기 표를 2026-09-01 이후로 세어 보는 방법이 있어요. 누적 0이면 석 달도 0이니, 누적 0인 작품부터 후보가 돼요.
3. 작업 환경에서 Supabase 를 부르려면 claude.ai 설정의 허용 도메인에 `qvfhqesqjymofstbfkfu.supabase.co` 를 넣어야 해요.

## 먼저 확인할 곳 (저장소 기록 기준, 화면 미확인)

화면을 보지 못했으니 모두 **추천: 두고 보기(다음 확인 때 먼저)** 예요.

| 이름 | id | 장소 | 저장소에서 본 걱정거리 | 확인한 화면 상태 | 추천 |
|---|---|---|---|---|---|
| 원장님께는 죄송하지만 | dental | 놀이 섬 | 주소가 `*.chatgpt.site`(ChatGPT 임시 호스팅). 만든 사람 계정·설정에 따라 사라지기 쉬운 주소 | 확인 못 함 | 두고 보기(가장 먼저 열어 볼 곳) |
| 오리어도록 소원나무 | wishtree | 골목 동쪽 | 같은 `*.chatgpt.site` 주소. 다른 사람이 쓴 소원이 그대로 보여 관리가 끊기면 낙서판이 될 수 있음 | 확인 못 함 | 두고 보기(먼저 열어 볼 곳) |
| 오늘부터 사장님 | onulsajang | 놀이 섬 | 알아둘 점에 'PC 키보드 권장, 휴대폰은 방패·활 조작이 불편' — 휴대폰 규칙에 걸릴 수 있음. 여울 /about/ 주소라 원본 주소도 확인 필요 | 확인 못 함 | 두고 보기(휴대폰 폭 확인) |
| Don't Blink Bro 눈싸움 | dontblink | 놀이 섬 | 'PC 권장(휴대폰은 일부)', 카메라 권한 필요 | 확인 못 함 | 두고 보기(휴대폰 폭 확인) |
| 후르츠.zip | fruitzip | 놀이 섬 | 'PC 권장'으로 적혀 있음 | 확인 못 함 | 두고 보기(휴대폰 폭 확인) |
| Cybernetic | cybernetic | 골목 서쪽 | 조작이 방향키·엔터·스페이스와 마우스뿐, 휴대폰 언급 없음 | 확인 못 함 | 두고 보기(휴대폰 폭 확인) |
| 작은 미술관 | museum | 골목 서쪽 | `*.fly.dev` 주소. 무료 서버는 잠들거나 꺼질 수 있음 | 확인 못 함 | 두고 보기 |
| Kanji Garden 칸지 가든 | kanjigarden | 골목 서쪽 | '개발 중'으로 적혀 있어 주소·내용이 바뀌었을 수 있음 | 확인 못 함 | 두고 보기 |
| 무로마치 순발력 두루마리 | muromachi | 놀이 섬 | '시제품 단계' — itch.io 페이지가 내려가거나 바뀌었을 수 있음 | 확인 못 함 | 두고 보기 |
| getdeck | getdeck | 도구 섬 | '가입이 필요할 수 있어요' — 가입 없이 첫 화면을 쓸 수 있는지 다시 볼 것 | 확인 못 함 | 두고 보기 |

참고: 기기검사소(devicecheck)는 노트북·모니터 검사 도구라 휴대폰에서 덜 쓰이는 게 자연스러워요. 휴대폰 규칙을 그대로 적용할지는 블루가 정할 일이라 목록에는 넣지 않았어요.

## 문을 연 가게 전체 목록 (82곳, 모두 '확인하지 못함')

| 목록 | id | 이름 | 장소 | 주소 |
|---|---|---|---|---|
| WORKS | eightbil | 80억 분의 1 | 광장 | https://1in8b.life |
| WORKS | bogidadi | 보기다디 Bogidadi | 광장 | https://bibiman1.itch.io/bogidadi |
| WORKS | mugunghwa | 무궁화 꽃이 피었습니다 | 놀이 섬 | https://mugunghwa.pages.dev |
| WORKS | photobooth | 딸깍 포토부스 | 광장 | https://www.switchclip.io/moments/play |
| WORKS | kimbap | 온라인 김밥운동회 | 광장 | https://kimbap-undonghoe.seadr22.workers.dev |
| WORKS | rocky | 로키사주 달빛 마을 | 광장 | https://www.rockysaju.com |
| WORKS | geungrak | 극락 동자승 클럽 | 광장 | https://geungrak.dongja.workers.dev/ |
| WORKS | smash | 메타버스 철거반 | 광장 | https://metasmash.vercel.app |
| WORKS | neuseun | 느슨한 마을 | 큰길 | https://neuseun-maeul.pages.dev |
| WORKS | gyeoljae | 결재사 | 큰길 | https://patrol.ai.kr/hall |
| WORKS | jasu | 자수하세요 | 큰길 | https://jasu-room.pages.dev/ |
| WORKS | gazua | 가즈아법당 | 큰길 | https://gazuasansa.vercel.app/ |
| WORKS | wizard | 선택받은 마법사 | 놀이 섬 | https://dorivoltgames.github.io/chosen-wizard |
| WORKS | sajang | 사장으로 살아남기 | 놀이 섬 | https://sajangnim.pages.dev |
| WORKS | domang | 도망 클럽 | 놀이 섬 | https://domang.club |
| WORKS | dental | 원장님께는 죄송하지만 | 놀이 섬 | https://dental-villain-3d.hijuju410.chatgpt.site |
| WORKS | heok | 헉! | 놀이 섬 | https://heok.kr/ |
| WORKS | geunimti | 그님티 | 놀이 섬 | https://geunimti.dingco.net/ |
| WORKS | imongu | 이뭔그 | 놀이 섬 | https://imongu.app/ |
| WORKS | warlords | 군웅서바이버 | 놀이 섬 | https://warlords-survivor.pages.dev/ |
| WORKS | beamline | Beamline | 놀이 섬 | https://anycallplusgmailcom.itch.io/beamline |
| WORKS | onepush | One Push | 놀이 섬 | https://pebblewick.itch.io/one-push |
| WORKS | waggle | Waggle | 놀이 섬 | https://talvex.itch.io/waggle |
| WORKS | cybernetic | Cybernetic | 골목 서쪽 | https://cybernetic.patbloom.art/ |
| WORKS | mongdor | 몽돌런 Mongdor Run | 골목 동쪽 | https://tedin.itch.io/mongdor-run |
| WORKS | gonfetti | Gonfetti | 놀이 섬 | https://gonfetti.com/ |
| WORKS | layerade | Layerade | 놀이 섬 | https://cluebell.itch.io/layerade |
| WORKS | muromachi | 무로마치 순발력 두루마리 | 놀이 섬 | https://miuni2026.itch.io/muromachi-microgame-scroll |
| WORKS | sukibare | 스키바레 취향 비교 | 놀이 섬 | https://k-games-jp.itch.io/sukibare |
| WORKS | jinsei | 진세이 (인생) | 놀이 섬 | https://kakukakusoft.itch.io/jinsei |
| WORKS | dontblink | Don't Blink Bro 눈싸움 | 놀이 섬 | https://vidrip.app/dontblinkbro/ |
| WORKS | fruitzip | 후르츠.zip | 놀이 섬 | https://fruitzip.xyz/ |
| WORKS | sainokawara | 사이노카와라 賽ノ河原 | 놀이 섬 | https://oka-project.com/games/sai-no-kawara |
| WORKS | moonjar | 달항아리 도깨비 Moon Jar Dokkaebi | 놀이 섬 | https://yiskr.itch.io/moon-jar-dokkaebi |
| WORKS | puzzlemaker | 리틀 퍼즐 메이커 Little Puzzle Maker | 놀이 섬 | https://dongniao.itch.io/little-puzzle-maker |
| WORKS | hitofude | 한 붓 침묵 Hitofude | 놀이 섬 | https://noren-hakoniwa.itch.io/hitofude |
| WORKS | hadal | HADAL 하달 | 큰길 | https://zonetwogames.itch.io/hadal |
| WORKS | onulsajang | 오늘부터 사장님 | 놀이 섬 | https://www.yeoulgame.com/about/sajang |
| WORKS | pamun | 파문 — 물결로 연주하는 악기 | 골목 서쪽 | https://jeiel85.github.io/pamun-ripple-tank/ |
| WORKS | kanjigarden | 칸지 가든 | 골목 서쪽 | https://devsplorer.itch.io/kanji-garden |
| WORKS | daebakmap | 대박지도 Daebak Map | 골목 서쪽 | https://daebakmap.com/ |
| WORKS | driplab | DRIP LAB 드립 랩 | 골목 서쪽 | https://rir.life/lab/drip-lab |
| WORKS | synfield | SYNFIELD 신필드 | 골목 동쪽 | https://synfield.space/ |
| WORKS | wishtree | 오리어도록 소원나무 | 골목 동쪽 | https://oreadorok-wishes.satine1203.chatgpt.site/en/ |
| WORKS | summit | SUMMIT 서밋 | 골목 동쪽 | https://real5683.itch.io/summit |
| WORKS | plinkwell | Plinkwell | 골목 서쪽 | https://kar1qan.itch.io/plinkwell |
| WORKS | catblock | Cat and Block | 놀이 섬 | https://paulrizzoli.itch.io/cat-and-block |
| WORKS | hanjanhae | 한잔해 | 광장 | https://hanjanhae.pages.dev |
| WORKS | restorer | The Restorer 복원가 | 놀이 섬 | https://real5683.itch.io/the-restorer |
| WORKS | mangmang | 망망대해 | 놀이 섬 | https://mangmang-ocean-3d.vercel.app |
| WORKS | soundgo | soundgo | 골목 서쪽 | https://sound.gojaehyun.com |
| WORKS | nolda | 놀다 가 | 골목 서쪽 | https://nolda-ga.last-bus.workers.dev |
| WORKS | museum | 작은 미술관 | 골목 서쪽 | https://museum3d-sundaypingpong.fly.dev |
| WORKS | mellomi | 마시멜로미 광장 | 골목 서쪽 | https://marshmallowmee-plaza.pages.dev |
| WORKS | julseo | 줄서 · 불구덩이 | 골목 동쪽 | https://julseo.co.kr |
| WORKS | eunha | 서울 밤하늘 | 골목 동쪽 | https://eunha.io/ |
| WORKS | hangang | K-한강 | 골목 동쪽 | https://k-hangang.com/world |
| WORKS | hypeseoul | HypeSeoul | 골목 동쪽 | https://hypeseoul.xyz/ |
| WORKS | lightsout | 오늘은 여기까지 | 골목 동쪽 | https://lightsout.goodthings.co.kr/ |
| WORKS | bruno | 브루노 사이먼 3D 포트폴리오 | 골목 동쪽 | https://bruno-simon.com/ |
| WORKS | wakato | WAKATO 살아 있는 행성 | 골목 동쪽 | https://www.wakato.tech/ |
| WORKS | haewoo | 해우소 · 속풀이 숲 | 골목 동쪽 | https://haewooso.net/ |
| TOOL_WORKS | hodadak | 호다닥 | 도구 섬 | https://hodadak.com/ |
| TOOL_WORKS | ezpz | EZPZ File | 도구 섬 | https://ezpzfile.com/ko |
| TOOL_WORKS | rawmd | raw-md | 도구 섬 | https://raw-md.pages.dev/ |
| TOOL_WORKS | labchure | LabChure | 도구 섬 | https://www.labchure.com/kr |
| TOOL_WORKS | getdeck | getdeck | 도구 섬 | https://getdeck.co/ |
| TOOL_WORKS | triplist | 트립리스트 | 도구 섬 | https://triplist.co.kr/ |
| TOOL_WORKS | fridge | 냉장고 재료로 찾기 | 도구 섬 | https://sungprofile.cloud/fridge/ |
| TOOL_WORKS | devicecheck | 기기검사소 | 도구 섬 | https://device-check-lab-eta.vercel.app/ |
| TOOL_WORKS | illog | 일록 | 도구 섬 | https://illog.one/ |
| TOOL_WORKS | variouslearn | 별별배움 | 도구 섬 | https://variouslearn.com/start |
| TOOL_WORKS | aptinsight | 아파트 인사이트 | 도구 섬 | https://map.apt-insights.com/s/yBIn1bCQcTEJycasrcn1gA |
| TOOL_WORKS | slatebloc | Slatebloc | 도구 섬 | https://slatebloc.com/ |
| TOOL_WORKS | myearthtoy | 나의 지구 장난감 My Earth Toy | 도구 섬 | https://myearthtoy.com/ |
| TOOL_WORKS | 3droll | 3DRoll 3D 주사위 | 도구 섬 | https://3droll.com/ |
| FAITH_WORKS | dallyeo | 달려가노라 | 성소 언덕 | https://dallyeoganora.vercel.app/ |
| FAITH_WORKS | onsuim | 온쉼 | 성소 언덕 | https://onsuim.vercel.app/ |
| FAITH_WORKS | crossero | 십자가로세로 | 성소 언덕 | https://crossero.com/ |
| FAITH_WORKS | sansa | 산사 | 성소 언덕 | https://sansatemple.com/ |
| HIDDEN_WORKS | camino | 카미노스피어 | 숨은 곳 | https://caminosphere.vercel.app/ |
| HIDDEN_WORKS | ssulo | 썰로세움 | 숨은 곳 | https://ssulo.com |

## 하지 않은 것

- 작품 사이트에서 로그인·글쓰기·결제 등 아무 행동도 하지 않았어요(사이트를 열지 못함).
- index.html 등 다른 파일은 고치지 않았어요.
