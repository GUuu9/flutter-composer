# 05. 구조·개발

main.dart → core/app.dart의 MobileApp → HomeScene의 빈 화면 순서입니다. main.dart가 core/di.dart의 createAppDependencies() 결과를 MobileApp에 전달합니다. app.dart는 화면·앱 수명, di.dart는 객체 생성·주입·정리를 담당합니다. 현재 기능/자원이 없으므로 Service·ViewModel·initialize/dispose를 더미로 만들지 않았습니다.

| 위치 | 역할 |
| :--- | :--- |
| lib/core/app.dart | 앱 진입 Widget·화면·앱 수명 |
| lib/scenes/home/home_scene.dart | 개발 시작점인 빈 Scaffold·SafeArea 본문 |
| lib/core/di.dart | 메인 DI·필요한 공유 자원의 생성/수명 |
| lib/scenes/기능 | 화면·화면 상태·내부 Model |
| lib/services/기능 | 공유 기능·payload 검증·기능 Model |
| lib/apis | 외부 호출 경계 |
| lib/components | 재사용 Widget |
| lib/utils·config·resource | 순수 함수·공개 설정·자산 경로 |
| resource | 실제 자산. 추가할 때 pubspec에 등록 |
| android·ios | 선택한 플랫폼만 포함하는 공식 생성 구조 |
| test | 실제 추가한 기능의 독립 검사 |
| .composer | 생성 상태·소유 파일 기록. 수동 성공 처리 금지 |

필요한 기능이 생기면 Widget → ViewModel → Service → Api로 나누고 필요한 의존성만 생성자로 주입합니다. 모든 계층을 강제하지 않으며 객체가 DI 전체를 참조하지 않습니다. 파일/기능 폴더는 snake_case입니다. Model은 소유 기능 옆에 두며 core/composition·최상위 models를 만들지 않습니다.

화면 구독은 Widget 종료 때 해제하고 비동기 결과는 해제 뒤 반영하지 않습니다. 화면이 공유 Service를 임의 종료하지 않습니다. 자원이 생기면 초기화 실패 시 역순 정리·원인 보존을 구현하고 모바일 종료 콜백은 보장되지 않는 것으로 다룹니다.

새 권한/플러그인은 플랫폼 지원·의존성·네이티브 설정·런타임 요청·거부 동작을 함께 문서화합니다. 앱에 포함되는 환경 파일/asset/빌드 값은 공개 정보입니다. 서버 비밀이나 서명 자료를 넣지 않습니다.

## 프런트엔드 파일과 State

Dart 파일·기능 폴더는 snake_case, 타입은 PascalCase, 함수·변수는 lowerCamelCase입니다. 기능이 생기면 아래 위치에서 실제 파일 경로·식별자·호출자를 기록합니다.

| 요소 | 위치와 역할 |
| :--- | :--- |
| Widget·Scene | `lib/scenes/<feature>/`의 화면 파일. 렌더링·입력·UI 수명 |
| Component | `lib/components/`의 재사용 Widget |
| ViewModel | 화면 기능 폴더. 화면 동작 조정·상태 갱신·비동기 결과 관리 |
| State | 별도 파일은 화면 폴더의 `<feature>_state.dart`. Widget·ViewModel 내부 상태는 실제 선언 위치. 선택 탭·로딩·오류·수신값 등 현재 화면 상태 |
| Model | 화면 또는 서비스 기능 폴더. 소유 기능의 데이터 구조 |
| Service | `lib/services/<feature>/`. 기능 처리·payload 검증 |
| Api | `lib/apis/`. 외부 전송과 응답 전달 |

별도 파일의 예시는 `lib/scenes/device_status/device_status_state.dart`에 둔 `DeviceStatusState`입니다. `StatefulWidget`의 비공개 `State<T>` 구현을 위젯과 같은 파일에 두는 경우도 실제 식별자를 기록합니다. 기본 예시의 선언 위치는 `home_scene.dart`이며 식별자는 `_HomeSceneState`입니다.

State의 초기값, 갱신 주체와 계기, 화면에 표시하는 위치, 구독 취소와 화면 이탈 후 결과 반영 여부를 적습니다. Widget의 로컬 상태와 ViewModel에 둔 상태는 각 선언의 파일·식별자를 적습니다. 적용하지 않는 요소는 이유를 적습니다.

## 외부 백엔드 연결

기본 구성의 실행 영역은 Flutter 앱과 선택한 Android/iOS 호스트입니다. 백엔드는 별도 서비스가 필요할 때 연결합니다. HTTP 기능을 연결하면 앱의 Api·Service 파일, 서버의 실제 HTTP 메서드·경로, 요청·응답 계약, 서버와 앱의 검증 위치를 대응시킵니다. 대표 정상·오류 응답이 화면 State에 반영되는 경로를 적습니다. BLE·TCP·UDP·MQTT는 선택 기능 문서에서 해당 전송과 상태·구독 수명을 확인합니다.

## StatelessWidget·StatefulWidget 시작 예시

생성 기본값은 StatelessWidget입니다. 아래 두 예시는 같은 파일의 대안이므로 하나만 사용합니다. 어느 쪽도 core/app.dart의 HomeScene 연결은 바꾸지 않습니다. MobileApp도 기본은 StatelessWidget이며 앱에서 실제 수명 처리가 필요해질 때 StatefulWidget으로 전환합니다.

### StatelessWidget

화면이 자체적으로 보관할 상태나 해제할 자원이 없을 때 사용합니다. 생성되는 기본 코드입니다.

```dart
// lib/scenes/home/home_scene.dart: 파일 전체 교체 예시 A
import 'package:flutter/material.dart';

class HomeScene extends StatelessWidget {
  const HomeScene({super.key});

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: SafeArea(child: SizedBox.expand()));
}
```

### StatefulWidget

화면이 입력·애니메이션 컨트롤러 등 UI 자원의 수명이나 로컬 상태를 소유해야 할 때 선택합니다. 아래는 전환용 빈 화면이며 실제 자원이 생길 때 필요한 필드·수명 메서드만 추가합니다.

```dart
// lib/scenes/home/home_scene.dart: 파일 전체 교체 예시 B (A와 동시 사용 금지)
import 'package:flutter/material.dart';

class HomeScene extends StatefulWidget {
  const HomeScene({super.key});

  @override
  State<HomeScene> createState() => _HomeSceneState();
}

class _HomeSceneState extends State<HomeScene> {
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: SafeArea(child: SizedBox.expand()));
}
```

빈 initState·dispose는 추가하지 않습니다. 화면이 소유한 컨트롤러·구독이 있으면 State에서 정리하고, DI가 소유한 공유 Service는 화면에서 종료하지 않습니다. 비동기 완료 후 setState를 호출할 때는 mounted와 요청 유효성을 확인합니다. 필요한 화면 상태·기능 로직이 커지면 ViewModel·Service로 분리합니다.
