# Android 앱 연결 방법

## 1. 호스트 구현

`example.quiz.QuizIntegration.Host`를 대상 앱에서 구현합니다.

- `nowMillis()`: `android.os.SystemClock.uptimeMillis()`.
- `gameActive()`: 올바른 게임/창이 활성화되고 입력 가능한지 확인.
- `touchBusy()`: 다른 제스처가 진행 중인지 확인.
- `releaseNormalGesture()`: 일반 자동 동작의 기존 누름을 해제.
- `tap(x,y,duration,guard,completion)`: 대상 앱의 접근성 터치 기능에 연결. 실제 전송 직전 `guard.allowed()`를 검사하고, 완료·취소·전송 실패 중 결과에 따라 `completion.completed(delivered)`를 정확히 한 번 호출.

큐에 넣었다는 이유로 완료를 보고하면 안 됩니다. `guard`가 거짓이거나 전송하지 못했다면 `completed(false)`를 호출합니다. 창·세션·오버레이 충돌·좌표 범위를 호스트도 확인해야 합니다. 퀴즈 입력 시간은45ms이고 무작위 대기를 추가하지 않습니다.

## 2. 화면 인식과 입력 연결

다음은 기존 포포작 캡처 연결과 같은 계산 예산을 쓰는 예제입니다. `vision`은 하나의 인식 작업 스레드에서 재사용합니다. `quiz`와 호스트 콜백은 하나의 직렬 Handler에서 실행합니다.

```java
// 앱 시작 시 한 번 생성
QuizVision vision = new QuizVision();           // 인식 worker 소유
QuizIntegration quiz = new QuizIntegration(host); // 직렬 제어 Handler 소유

// 인식 worker에서: pixels는 캡처 영역 전체의 width*height ARGB int[]
// capturedAt는 실제 캡처 시점의 uptimeMillis. 처리 완료 시각으로 바꾸지 않기.
Frame frame = Frame.normalize(pixels, width, height);
long age = Math.max(0L, SystemClock.uptimeMillis() - capturedAt);
long budgetNs = Math.min(250L, Math.max(0L, 450L - age)) * 1_000_000L;
QuizVision.Observation observation = vision.inspect(frame, budgetNs);
CenteredCropCoordinates mapping = new CenteredCropCoordinates(
    width, height, screenRect.left, screenRect.top,
    screenRect.width(), screenRect.height());

// 관측 결과와 해당 캡처 시각/좌표를 직렬 제어 Handler에 함께 전달
// 아래 호출과 실제 guard/completion/reset/suspend는 모두 그 Handler에서 실행
boolean blocked = quiz.onObservation(observation, capturedAt, mapping);
if (blocked) return; // 이 프레임에서는 일반 자동 입력 금지
// 여기서 대상 앱의 일반 자동 동작을 계속
```

`screenRect`는 pixels 전체가 실제 화면에서 차지하는 사각형입니다. 원래 게임 창을 잘라 캡처했다면 창 원점·축소비를 모두 반영합니다. 정규화에 쓴 중심16:9 크롭과 터치 역변환 영역이 같아야 합니다. 울트라와이드 전체 너비에768기준 X를 단순 비례시키지 마세요.

최대250ms는 비교 계산 예산입니다. 인식 전에 이미 오래된 캡처라면 예산을 줄여 입력 최신성600ms에150ms 여유를 둡니다. `rank==0`은 미확정이며 누를 답이 아닙니다. `onObservation`은 후보를 다시 신뢰도 확인한 뒤 `Host.tap`을 호출하므로 관측 rank를 직접 터치하지 마세요.

## 3. 중단·창 변경·동시성

앱 정지·게임/창/캡처 영역/배율/회전/세션 변경 때 실제 제스처도 호스트가 중지하고 `quiz.reset()`을 호출합니다. 일시적으로 유효한 화면이 없으면 `quiz.suspend()`를 호출합니다. `suspend`는 이미 확인한 퀴즈의 일반 입력 차단을 유지합니다.

인식 worker에서 `onObservation`을 직접 호출하면서 다른 스레드에서 완료 콜백을 실행하지 마세요. 관측 결과 전달·guard·completion·reset·suspend를 하나의 직렬 실행 문맥에서 처리합니다. 처리 중 화면 픽셀을 수정하지 않도록 복사 또는 소유권 이전을 사용하세요. 카메라 화면이나 다른 게임 창을 크퀘 화면으로 전달하지 마세요.

모듈은 캡처 권한이나 접근성 서비스를 생성하지 않습니다. `com.cq.popo` 전용 브리지는 분리 대상에서 제외했으므로 대상 앱의 기존 화면/입력 구현에 위 인터페이스를 연결해야 합니다.


## v2.0.2 캡처 토큰과 재개 검색

`QuizVision`의 미완료 검색은 worker 전용입니다. `reset()`은 AtomicLong 요청만 바꾸며 다음 worker 호출이 초기화를 적용합니다. 이전 세션의 큐 작업이 reset 뒤에 시작할 수 있으므로, reset 호출만으로 캡처의 출처가 증명되지는 않습니다. 작업에 캡처 시점의 세션 토큰을 보관하고 worker에서 그 토큰이 바뀔 때마다 인식 상태를 초기화하세요.

기존 서비스용 어댑터는 다음 호출로 이 검사를 대신합니다.

```java
QuizVision.Observation observation = FishingQuizAdapter.inspect(
    vision, frame, capturedAt, now,
    capturedCaptureEpoch, capturedPolicyGeneration, capturedSourceGeneration);
```

다섯 long 값 중 앞의 둘은 실제 캡처/현재 시각, 뒤의 셋은 캡처 시점 토큰입니다. 현재 서비스의 최신 토큰으로 이전 캡처를 다시 표시하지 마세요. 이전4인자 API는 각 호출을 독립 처리하며 재개 검색을 이어가지 않습니다. 결과를 제어 Handler에 전달할 때도 기존 캡처·세션 토큰을 그대로 확인하세요. 최신성600ms를 넘은 관측은 답·신뢰도에 반영하지 말고 기존 suspend 경로로 처리합니다.

현재 완전한 위 용사4명이 저장된 순서와 충돌하면 답을 차단합니다. 빈 화면만으로 충돌을 해제하지 않습니다. 같은 순서가 다시 보이거나 UI·대상·세션·다시보기가 초기화될 때까지 기다립니다. 새로 캡처한 아래 용사의 식별이 애매해도 기존 검색을 답으로 사용하지 않습니다. 이 보류는9초 자동 다시보기와 무제한 재시도를 막지 않습니다.


`Observation.questionConflict`는 캡처의 대상·위 용사 순서가 이전 답과 호환된다고 확인할 수 없다는 구조화된 신호입니다. 신뢰도 필터가 새 관측을 만들 때 이 값을 버리지 마세요. 어댑터와 표준 연결은 이 신호·대상 해시·UI를 함께 확인하여 대기 중 이전 입력을 무효화하고 이전 완료 콜백을 무시합니다. 같은 문제의 정상 이동/일시적 위 용사 소실은 호환된 관측을 유지합니다. `rank==0`만으로 다른 문제라고 판단하지 않습니다.
