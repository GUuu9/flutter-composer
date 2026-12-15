# Android 사용자 동작 확인 조합

## 2026-12-15: Flutter 3.50.1 기반 제품 앱

사용자가 Flutter SDK를 3.50.1로 올린 뒤 Android 정상 동작을 확인하고 변경 사항을 pull했다고 보고했습니다. **Android 정상 동작은 사용자 확인 결과**이며 이 문서 작성 환경에서 다시 빌드·실행한 결과가 아닙니다. Flutter 전체 배포판의 최신 여부나 다른 플랫폼의 호환성을 검증한 기록도 아닙니다.

근거 저장소는 `project/knetz_repeater_ui`, 확인한 pull 소스는 커밋 `f26e743dd78a0d5fab413cb9e6f8f262a73dd2ee`입니다. 앱 버전은 `1.1.0+6`입니다. 보고 접수일은 2026-12-15이며 실제 시험일·기기·Android OS·빌드 머신/CPU·debug/release 구분·실행 명령/로그는 전달되지 않았습니다. 스토어 배포·난독화·모든 기능의 검증 완료를 뜻하지 않습니다.

### 소스에서 확인한 값

| 항목 | 적용/기록 값 | 근거와 확인 수준 |
| :--- | :--- | :--- |
| Flutter SDK | 3.50.1 | 앱 `.fvmrc`, `versions.json`, 사용자 보고 |
| Dart SDK | 3.14.0 | 앱 `versions.json` 기록; 이 환경에서 SDK 실행 확인 안 함 |
| Android Gradle Plugin | 9.3.2 | `android/settings.gradle.kts` |
| Kotlin | AGP 내장 Kotlin | 외장 Kotlin plugin 선언 없음, `android.builtInKotlin=true` |
| Gradle Wrapper | 9.5.0 | Wrapper distributionUrl |
| Gradle 실행 JDK | 17 | `versions.json` 기록; 실제 Gradle JVM 로그 미제공 |
| Java 소스/바이트코드 타깃 | 17 / 17 | `android/app/build.gradle.kts` compileOptions |
| Android minSdk | 28 | 앱 Gradle 명시 |
| Android compileSdk / targetSdk | 37 / 37 | 앱 Gradle 명시 |
| NDK | 28.2.13676358 | `versions.json` 기록; 앱 Gradle은 `flutter.ndkVersion` 참조 |
| Build-Tools | 36.0.0 | `versions.json` 기록; 앱 Gradle에 buildToolsVersion 명시 없음 |
| Command-line Tools | 12.0 | `versions.json` 기록; 설치/실제 선택 버전 미확인 |

NDK·Build-Tools·실행 JDK는 기록값을 실제 빌드 선택값으로 단정하지 않습니다. 같은 조합을 재현할 때 해당 SDK의 Flutter 기본값·AGP 선택 결과와 실제 빌드 로그를 대조해야 합니다.

### 앱에 포함된 호환 설정

- `android.newDsl=false`: reactive_ble_mobile 5.6.0의 protobuf 설정이 사용하는 구형 Android DSL 호환 목적입니다.
- `android.builtInKotlin=true`: AGP 내장 Kotlin 사용을 명시합니다. 외장 Kotlin 버전 문자열을 `built-in`으로 바꾸는 것과 다릅니다.
- `kotlin.incremental=false`: 원본 주석상 Windows의 Pub 캐시 C:와 프로젝트 E: 사이 상대 경로 문제에 대한 조치입니다. 모든 앱의 공통 필수 조건으로 일반화하지 않습니다.
- `sourceSets.getByName("main").java.srcDir("src/main/kotlin")`: 앱의 Kotlin 소스 경로를 포함합니다.
- 앱의 직접 의존성 기록은 flutter_reactive_ble 5.6.0·permission_handler 13.1.1입니다. 이 패키지를 빈 앱에 자동 추가하거나 위 호환 설정을 일괄 복사하지 않습니다.

서명은 해당 제품 앱의 로컬 설정으로 분리되어 있습니다. 키·비밀번호·서명 파일은 수집하거나 Composer에 복사하지 않았습니다.

### Composer 생성 기준과의 구분

Composer의 기본 `versions.json`·`.fvmrc`는 기존 Flutter 3.35.7 조합을 유지합니다. 이번 기록은 **제품 앱의 사용자 Android 확인 조합**이며 Composer로 3.50.1 새 앱을 생성하는 경로의 검증 완료가 아닙니다.

현재 생성기의 configurePlatforms는 외장 `org.jetbrains.kotlin.android` 플러그인과 기존 Flutter 공식 템플릿 패턴을 전제로 합니다. 새 조합은 AGP 내장 Kotlin을 사용하므로 versions.json의 숫자만 교체해서는 생성기 호환성이 보장되지 않습니다. 새로운 기본 생성 조합으로 전환하려면 공식 3.50.1 템플릿·선언/치환 계약을 비교하고 별도 임시 새 앱에서 요청된 범위의 생성 검증을 진행해야 합니다. 기존 iOS 기준 기록은 이번 Android 확인으로 갱신하지 않습니다.

이 PC의 앱 `.fvm/flutter_sdk` 링크는 확인 당시 기존 3.35.7 설치본을 가리켰습니다. 이는 pull된 `.fvmrc`의 선택 선언과 다르며 원격 사용자가 시험한 SDK를 부정하는 근거는 아닙니다. 링크를 수정하거나 SDK 설치·FVM 선택·실행은 하지 않았습니다.

### 검사 결과

이번 작업은 pull 소스의 SDK 선택 선언·버전 기록·Gradle 설정·의존성 선언/lock을 읽고 문서와 대조했습니다. SDK 설치, pub 다운로드, analyze/test, 앱 생성, Gradle/Xcode 빌드·기기 실행은 수행하지 않았습니다. iOS 신규 조합 동작은 미검증입니다.
