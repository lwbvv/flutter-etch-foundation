# Flutter Etch Foundation — CLAUDE.md

## 프로젝트 개요

Flutter 앱 개발을 위한 foundation 패키지. 비즈니스 로직과 무관한 공통 유틸리티, 네트워크, 스토리지, UI 도구들을 제공한다.

---

## 디렉토리 구조

```
lib/src/
├── pure/                          # 외부 라이브러리 의존 없는 순수 Dart/Flutter 코드
│   ├── essential/
│   │   ├── castle_router/         # 커스텀 라우팅 아키텍처 (Screen, Controller, Router, Castle)
│   │   ├── error/                 # 공통 에러 베이스 클래스 (CommonError)
│   │   ├── model/                 # 공통 모델 (Encodable 등)
│   │   └── util/                  # Logger, Debounce, Throttle, 각종 Extension 등
│   └── ui/
│       └── ui_tool_kit/           # 순수 Flutter UI 컴포넌트
│
└── third_party_dependent/         # 외부 패키지에 의존하는 코드
    ├── essentials/
    │   ├── network/               # HttpConnector, Target, NetworkError, 인터셉터
    │   ├── preference_store/      # SharedPreferences / SecureStorage 래퍼
    │   ├── data_analytics/        # Firebase Analytics 등 멀티 플랫폼 분석 브로드캐스터
    │   ├── sugar_app/             # AppEnvironment (fake/local/dev/stage/qa/prod)
    │   ├── classic_navigator/     # 클래식 Navigator 래퍼
    │   ├── domain/                # 공통 도메인 모델 (PaginatedResult, Price, Currency 등)
    │   ├── result.dart            # Result<S, E> sealed 클래스
    │   ├── either.dart            # Either<L, R> sealed 클래스
    │   ├── pulse.dart             # 일회성 소비 값 래퍼 (Pulse<T>)
    │   ├── sentinel.dart          # 값 없이 성공/실패만 표현할 때 사용
    │   ├── identifier_equatable.dart  # ID 기반 동등성 비교 추상 클래스
    │   ├── di_container.dart      # GetIt 싱글턴 (getIt)
    │   └── dispatcher.dart        # EventBroker<K, V> (이벤트 브로커)
    └── ui/
        └── ui_tool_kit/           # third-party 의존 UI 컴포넌트 (이미지, 스켈레톤, 스크롤 등)
```

---

## 핵심 설계 원칙

### 1. pure vs third_party_dependent 분리
- `pure/`: 외부 패키지 의존 없는 코드만 위치. 이식성 최우선.
- `third_party_dependent/`: 외부 패키지 의존이 필요한 코드. 라이브러리를 직접 노출하지 않고 반드시 래핑해서 사용.

### 2. 타입 안전 에러/결과 처리
- **`Result<S, E>`**: 성공/실패를 타입으로 표현. `Result.ok(value)` / `Result.failure(error)`. `when(ok, failure)`로 처리.
- **`Either<L, R>`**: 두 가지 타입 중 하나를 명확하게 표현. `when(left, right)`로 처리.
- **`Sentinel`**: 값 없이 성공 여부만 필요한 경우 `Result<Sentinel, E>`로 사용.
- **`CommonError`**: 모든 에러 클래스는 이를 상속. `NetworkError`도 마찬가지.

### 3. 라이브러리 격리 (typedef 패턴)
- 외부 라이브러리(Dio 등)를 직접 노출하지 않는다.
- `typedef`로 내부 타입을 재정의해 의존을 격리한다.
  ```dart
  typedef Interceptor = dio.Interceptor;
  typedef CancelToken = dio.CancelToken;
  ```

### 4. 프레젠테이션 아키텍처 (Castle Router)
- `Screen<C extends Controller>`: UI 위젯. Controller를 생성자로 주입받는다.
- `Controller`: 비즈니스 로직. `HasRouter<R>` mixin으로 라우터를 가질 수 있다.
- `Router`: 네비게이션 추상화. `pop`, `popUntil` 등.
- `NamedBuilder<P>` / `QueryBuilder<P>`: 라우트별 화면 생성 빌더.

### 5. DI
- `get_it`의 싱글턴 `getIt`을 `di_container.dart`에서 노출. 프로젝트 전역에서 `getIt`을 통해 의존성을 해결.

---

## 주요 클래스 사용법

### Result
```dart
Future<Result<Response, NetworkError>> request(Target target) { ... }

final result = await connector.request(target);
result.when(
  ok: (response) => ...,
  failure: (error) => ...,
);
```

### Pulse
- `Pulse<T>`는 값을 한 번만 소비해야 할 때 사용 (예: 일회성 이벤트).
- `shouldConsume`이 true일 때만 처리. `value`에 접근하면 소비 처리됨.

### EventBroker
- 키-값 기반 이벤트 브로커. 모듈 간 느슨한 결합에 사용.
  ```dart
  broker.register(MyEvent.key, (value) => ...);
  broker.dispatch(MyEvent.key, value);
  ```

### Logger
- `Logger.d()`, `.i()`, `.w()`, `.e()` 등으로 사용. 디버그 빌드에서만 출력.
- 로그 레벨: verbose, debug, info, warning, error, critical.

### PreferenceStore
- `SharedPreferences` 래퍼. 타입별 키 enum(`PreferenceStoreIntValueKey` 등)으로 타입 안전하게 접근.
- `removeAll()`로 전체 초기화 가능.

### HttpConnector
- Dio 래퍼. `Target`으로 요청 정의, `Result<Response, NetworkError>` 반환.
- 인터셉터 목록을 생성자로 주입.

### AppEnvironment
- `fake`, `local`, `dev`, `stage`, `qa`, `prod` 환경 상수 제공.
- `connectedNetwork` 리스트로 실제 네트워크 연결 여부 판별.

---

## 코드 스타일

- Dart 표준 스타일 준수.
- `sealed class` 패턴으로 패턴 매칭 활용.
- `freezed`를 사용하는 모델은 `.freezed.dart` 파일을 생성. 직접 수정 금지.
- `index.dart`로 폴더 내 공개 API를 하나의 파일로 re-export.
- 외부에 노출하지 않아야 할 클래스는 `_`(private) 처리.
- 주요 동작(네트워크 요청, 스토리지 읽기/쓰기, 분석 이벤트 등)은 반드시 `Logger`로 로그를 남긴다.

---

## 워크플로우

- 코드 생성(`freezed`, `json_serializable`)이 필요한 경우:
  ```bash
  dart run build_runner build --delete-conflicting-outputs
  ```
- 타입 체크:
  ```bash
  dart analyze
  ```
- 테스트 실행 (성능상 단일 테스트 선호):
  ```bash
  flutter test test/flutter_etch_foundation_test.dart
  ```

---

## 의존성 추가 시 주의사항

- 새로운 외부 패키지를 추가할 경우 `third_party_dependent/` 하위에 래퍼 클래스를 만들어 격리한다.
- `pure/`에는 외부 패키지 import를 추가하지 않는다.
