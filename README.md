# 배달절약단 (Delivery Savers)

가까운 대학생끼리 배달 음식을 함께 주문하고 배달팁을 나누는 서비스예요.
기능과 규칙은 [서비스 기획 요약](docs/product.md)을 봐요.

Flutter 앱과 Spring Boot 서버를 한 저장소에서 관리해요.

| 폴더 | 내용 |
| --- | --- |
| `frontend` | Flutter 앱 (Android, iOS) |
| `backend` | Spring Boot 서버 (Java 21, Gradle) |

## 준비

- Flutter 3.47.4
- JDK 21
- Android Studio (Android SDK, 에뮬레이터)
- iOS 앱을 빌드하려면 Mac과 Xcode

## 서버 실행

```sh
cd backend
./gradlew bootRun
```

Windows PowerShell에서는 `.\gradlew.bat bootRun`을 써요.
<http://localhost:8080/actuator/health>에서 `UP`이 보이면 정상이에요.

## 앱 실행

에뮬레이터를 켠 뒤 실행해요.

```sh
cd frontend
flutter pub get
flutter run
```

## PR 전 검사

```sh
cd backend
./gradlew build
```

```sh
cd frontend
dart format lib test
flutter analyze
flutter test
```

브랜치·커밋·PR 규칙은 [CONTRIBUTING.md](CONTRIBUTING.md)를 봐요.
