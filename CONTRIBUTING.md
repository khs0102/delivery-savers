# 팀 작업 규칙

## 작업 순서

1. 이슈를 만들거나 맡을 이슈를 정해요.
2. `main`에서 새 브랜치를 만들어요.
3. 작게 나눠 커밋하고 push해요.
4. PR을 만들고 팀원 2명 이상의 승인을 받아요.
5. squash merge로 합치고 브랜치를 지워요.

`main`에는 직접 push하지 않아요. 저장소를 처음 만드는 첫 커밋만 예외예요.

## 담당

각자 맡은 기능의 앱과 서버를 함께 만들어요.

| 파트 | 기능 | 담당 |
| --- | --- | --- |
| A | 가입, 로그인, 약관 동의, 학교 인증, 계정 설정 | [cmg2032](https://github.com/cmg2032) |
| B | 프로필, 거주 구역, 마이페이지, 식당·메뉴, 방 목록·상세 | [3004jip](https://github.com/3004jip) |
| C | 방 만들기, 참여, 취소, 10분 미결제 퇴출 | [Tonyjoo11](https://github.com/Tonyjoo11) |
| D | 배달팁 계산, 결제, 환불, 이용 내역 | [lclee0520](https://github.com/lclee0520) |
| E | 매칭 종료, 주문·배달 상태, 픽업, 신고·문의 | [Haeram7](https://github.com/Haeram7) |

다른 파트도 쓰는 테이블이나 API를 바꿀 때는 먼저 그 파트 담당자에게 알려요.

## 폴더 구조

앱과 서버 모두 `controller`, `screens` 같은 종류가 아니라 도메인(기능)별로 폴더를 나눠요.

```text
backend/src/main/java/com/deliverysavers/backend/
  room/       RoomController, RoomService, ...
  payment/
  common/

frontend/lib/
  room/       room_list_screen.dart, room_api.dart, ...
  payment/
  common/
```

| 도메인 | 내용 |
| --- | --- |
| `auth` | 가입, 로그인, 약관 동의 |
| `school` | 학교 인증 |
| `user` | 프로필, 거주 구역, 계정 설정 |
| `room` | 방 목록·생성·참여, 매칭 종료 |
| `payment` | 선결제, 배달팁 계산, 환불 |
| `order` | 주문·배달 상태, 픽업, 이용 내역 |
| `support` | 신고, 경고·제재, 문의 |
| `common` | 여러 도메인에서 함께 쓰는 코드 |

- 앱과 서버에서 같은 도메인 이름을 써요.
- 폴더는 첫 코드를 넣을 때 만들어요. 빈 폴더를 미리 만들지 않아요.
- 한 도메인에서만 쓰는 코드는 `common`에 넣지 않아요.
- 테스트도 같은 도메인 폴더에 둬요.

## 브랜치

`종류/이슈번호/작업명` 형식으로 써요. 작업명은 영어 소문자와 `-`를 사용해요.

```text
feature/12/login
fix/15/cart-total
docs/3/convention
```

이슈가 없으면 번호를 빼요. 예: `docs/readme`

## 커밋과 PR 제목

`TYPE(영역): 한국어 요약` 형식으로 써요.

```text
FEAT(Backend): 로그인 구현
FIX(Frontend): 장바구니 합계 오류 수정
DOCS(Repo): 팀 작업 규칙 추가
```

| TYPE | 언제 쓰나요 |
| --- | --- |
| `FEAT` | 새 기능 |
| `FIX` | 버그 수정 |
| `REFACTOR` | 동작은 그대로 두고 코드 구조 개선 |
| `STYLE` | 포맷 등 동작과 관계없는 코드 정리 |
| `TEST` | 테스트 추가·수정 |
| `DOCS` | 문서 |
| `CHORE` | 설정, 의존성 등 그 밖의 작업 |
| `CI` | GitHub Actions 등 자동 검사·배포 |

- 영역은 바뀐 부분을 적어요. 예: `Frontend`, `Backend`, `Infra`, `Docs`, `Repo`
- 영역이 여러 개면 `Frontend, Backend`처럼 쉼표로 구분해요.
- PR 제목이 squash 커밋 제목이 돼요. PR 번호는 GitHub가 붙이므로 직접 쓰지 않아요.

## 이슈

- 버그 또는 기능 양식을 골라요.
- 제목은 `영역: 한국어 요약`으로 써요. 예: `Backend: 로그인 구현`
- 완료 기준을 적어서 언제 끝난 일인지 알 수 있게 해요.

## PR

- PR 하나에는 한 가지 목적만 담아요.
- PR 템플릿을 채우고, 실제로 실행한 테스트만 체크해요.
- 이슈를 전부 해결했을 때만 `Closes #이슈번호`를 써요. 일부만 했다면 `Refs #이슈번호`를 써요.
- 화면이 바뀌면 스크린샷을 넣어요.

## 결정 기록

DB나 결제 방식처럼 큰 결정은 [결정 기록](docs/decisions.md)에 이유와 함께 두세 줄로 적어요.

## 커밋하면 안 되는 것

- 비밀번호, API 키, `.env` 같은 비밀값
- 개인 PC 경로나 편집기 설정

실수로 비밀값을 push했다면 바로 팀에 알리고 키를 새로 발급해요. 커밋을 지우는 것만으로는 안전하지 않아요.
