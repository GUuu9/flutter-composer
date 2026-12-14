# 앱 아이콘·표시 이름 변경

생성 후 앱 개발자가 직접 수행하는 절차입니다. 선택한 플랫폼의 항목만 적용합니다. Composer는 아이콘 생성·이름 변경·빌드·설치를 자동 수행하지 않으며 기존 앱을 갱신하지 않습니다. 추가 Dart 패키지 없이 네이티브 리소스를 수정합니다.

## 1. 무엇을 바꾸는지

| 항목 | 역할 | 수정 위치 |
| :--- | :--- | :--- |
| Android 표시 이름 | 홈 화면·앱 목록의 이름 | `android/app/src/main/AndroidManifest.xml`의 application `android:label` |
| iOS 표시 이름 | 홈 화면의 이름 | `ios/Runner/Info.plist`의 `CFBundleDisplayName` |
| Android 아이콘 | 런처 이미지 | `android/app/src/main/res/`와 Manifest `android:icon` |
| iOS 아이콘 | AppIcon 자산 | `ios/Runner/Assets.xcassets/AppIcon.appiconset/` |

표시 이름은 Dart package 이름(`pubspec.yaml`의 name), Android applicationId/namespace, iOS Bundle Identifier와 다릅니다. 이름·아이콘만 교체할 때 식별자·서명·MainActivity 패키지·Dart import를 바꾸지 않습니다. `MaterialApp.title`이나 AppBar 제목은 네이티브 홈 화면 이름을 대체하지 않습니다. 스토어 상품명·목록 이미지는 콘솔에서 별도로 관리합니다.

작업 전 앱 Git의 변경 상태를 확인하고 대상 파일을 보관합니다. 아래 파일은 공식 Flutter 생성 결과이며 실제 파일의 기존 선언에 병합합니다. 새 앱을 다시 생성해 기존 앱을 덮어쓰지 않습니다.

## 2. Android 표시 이름

앱 모듈의 main Manifest에서 application의 기존 `android:label` 값만 바꿉니다. 기존 `android:name`, 아이콘, BLE 등 권한, activity 설정을 유지합니다.

```xml
<!-- 파일: android/app/src/main/AndroidManifest.xml -->
<!-- 기존 application 시작 태그의 android:label 값만 교체하는 속성 예시입니다. -->
<!-- 문서의 태그를 Manifest 전체로 복사하지 마세요. -->
<application android:label="My App" />
```

`My App`은 원하는 표시 이름으로 교체합니다. `&` 등 XML 특수 문자는 `&amp;`처럼 이스케이프합니다. 다국어가 필요하면 기존 `res/values/strings.xml`에 아래 항목을 병합하고 label을 `@string/app_name`으로 연결합니다. 파일이 없다면 resources 루트를 포함해 새로 만듭니다.

```xml
<!-- 파일: android/app/src/main/res/values/strings.xml -->
<!-- 기존 resources 안에 string을 병합합니다. 파일이 없다면 아래 전체를 생성합니다. -->
<resources>
    <string name="app_name">My App</string>
</resources>
```

```xml
<!-- 파일: android/app/src/main/AndroidManifest.xml -->
<!-- application의 기존 android:label 속성을 아래 참조로 교체하는 예시입니다. -->
<application android:label="@string/app_name" />
```

한국어 등 번역이 필요하면 `values-ko/strings.xml` 등에 같은 키를 추가합니다. build flavor나 debug Manifest, launcher activity/activity-alias가 label/icon을 별도 지정했다면 해당 빌드 변형의 최종 merged Manifest도 확인합니다. [Android application 속성](https://developer.android.com/guide/topics/manifest/application-element)

## 3. iOS 표시 이름

`ios/Runner/Info.plist`의 기존 `CFBundleDisplayName` 항목을 수정합니다. 키가 없다면 최상위 dict 안에 한 번만 추가합니다.

```xml
<!-- 파일: ios/Runner/Info.plist -->
<!-- 최상위 dict 안의 기존 키/값만 교체하며 다른 설정은 유지합니다. -->
<key>CFBundleDisplayName</key>
<string>My App</string>
```

`CFBundleName`은 짧은 번들 이름/표시 이름의 대체값으로 사용되는 별도 키입니다. 홈 화면 이름 변경은 `CFBundleDisplayName`을 우선 수정하고 `CFBundleIdentifier`, Xcode의 PRODUCT_BUNDLE_IDENTIFIER는 유지합니다. 지역화된 `InfoPlist.strings`가 있으면 같은 키의 번역도 맞춥니다. [Apple CFBundleDisplayName](https://developer.apple.com/documentation/bundleresources/information-property-list/cfbundledisplayname)

## 4. 아이콘 원본 준비

원본 로고는 벡터 또는 충분한 해상도로 보관합니다. iOS의 기존 AppIcon 방식에는 배경까지 채운 불투명 1024×1024 PNG를 준비하고, Android 적응형에는 전경 로고와 배경을 분리합니다. 작은 크기에서도 읽히도록 복잡한 글씨를 줄입니다. 네이티브 아이콘을 위해 Flutter assets 등록은 필요하지 않습니다. 화면 로고·알림 작은 아이콘·스플래시 화면은 별도 자산입니다.

### Android

1. Android Studio에서 생성 앱의 `android/`를 열고 Android 보기의 `app/src/main/res`에서 **New → Image Asset**을 선택합니다.
2. **Launcher Icons (Adaptive and Legacy)**, 이름 `ic_launcher`를 선택합니다. Foreground·Background와 지원되는 경우 Monochrome 레이어를 설정합니다.
3. 원형·둥근 사각형 등 미리보기에서 잘림을 확인하고 main 출력과 덮어쓰기 파일을 검토합니다.
4. Manifest의 기존 `android:icon="@mipmap/ic_launcher"`와 생성 파일명이 일치하는지 확인합니다. `roundIcon`은 실제 생성한 리소스가 있을 때만 연결합니다.

Image Asset Studio가 밀도별 리소스를 생성합니다. 적응형 XML이 추가되면 해당 XML의 전경/배경 참조도 함께 관리합니다. PNG만 나중에 바꾸면 XML이 선택되는 기기에서는 이전 로고가 보일 수 있습니다. [Android 아이콘 생성](https://developer.android.com/studio/write/create-app-icons)

적응형 레이어는 108×108dp이며 핵심 로고는 중앙 66×66dp 안전 영역 안에 배치합니다. 시스템이 모양을 결정하므로 모서리 마스크를 미리 굽지 않습니다. 테마 아이콘은 런처/사용자 설정에 따라 색이 달라집니다. [적응형 아이콘 규격](https://developer.android.com/develop/ui/compose/system/icon_design_adaptive)

기존 비트맵 방식만 수동 교체할 때는 다음 파일명과 크기를 유지합니다.

| `android/app/src/main/res/` 하위 | 파일 | 픽셀 크기 |
| :--- | :--- | :--- |
| `mipmap-mdpi` | `ic_launcher.png` | 48×48 |
| `mipmap-hdpi` | `ic_launcher.png` | 72×72 |
| `mipmap-xhdpi` | `ic_launcher.png` | 96×96 |
| `mipmap-xxhdpi` | `ic_launcher.png` | 144×144 |
| `mipmap-xxxhdpi` | `ic_launcher.png` | 192×192 |

### iOS

1. Xcode에서生成 앱의 `ios/Runner.xcworkspace`를 열고 Runner → Assets.xcassets → **AppIcon**을 선택합니다.
2. 현재 다중 크기 방식이면 각 슬롯에 맞는 PNG를 배치합니다. 예: 20pt @2x=40px, 60pt @3x=180px, 83.5pt @2x=167px, ios-marketing=1024px입니다. iPad 슬롯도 지원 대상에 맞춰 유지합니다.
3. 직접 교체할 때는 `AppIcon.appiconset/Contents.json`의 filename·size·scale과 실제 이미지 이름/크기를 일치시킵니다. 파일명만 바꿔서는 해상도가 바뀌지 않습니다.
4. Runner target의 App Icons Source와 Debug/Profile/Release의 `ASSETCATALOG_COMPILER_APPICON_NAME`이 `AppIcon`인지 확인합니다.

현재 Xcode가 지원하면 단일 1024×1024 이미지로 크기별 자산을 생성하는 방법도 있습니다. 사용 중인 다중 이미지 세트를 유지해도 되며, 이 작업만을 위해 Xcode·SDK를 업그레이드하지 않습니다. 기본 아이콘의 모서리는 시스템이 처리하도록 정사각형 원본을 사용합니다. [Apple AppIcon 설정](https://developer.apple.com/documentation/xcode/configuring-your-app-icon), [AppIcon 파일 형식](https://developer.apple.com/library/archive/documentation/Xcode/Reference/xcode_ref-Asset_Catalog_Format/AppIconType.html)

## 5. 적용·확인·보관

네이티브 리소스이므로 hot reload/hot restart만으로 반영을 판단하지 않습니다. 준비된 환경에서 앱을 종료한 뒤 다시 빌드·설치합니다. iOS 명령은 [빌드·배포](06-build-and-release.md)의 Bundler 환경과 서명 절차를 따릅니다.

```bash
# 실행 위치: 생성 앱 루트. 기기ID는 flutter devices에 나온 실제 ID로 교체합니다.
fvm flutter devices
fvm flutter run -d 기기ID
```

- 홈 화면·앱 목록·검색/설정에서 이름과 크기별 아이콘, 잘림을 확인합니다. 긴 이름은 기기/런처가 줄여 표시할 수 있습니다.
- 이전 표시가 남으면 실제 실행 앱/빌드 변형, merged Manifest, AppIcon Source, 런처 캐시를 확인합니다. 삭제 후 재설치는 저장값 등 앱 데이터가 사라질 수 있으므로 마지막 수단으로 둡니다.
- 네이티브 리소스·Manifest·Info.plist·Contents.json의 변경을 앱 Git에 보관하고 캐시·빌드 결과·서명 비밀은 제외합니다.
- 스토어 배포는 기존 식별자와 서명을 유지하고 해당 콘솔의 버전/업로드 조건을 따릅니다. 아이콘·표시 이름 변경 자체가 다른 앱 식별자를 요구하지는 않습니다.

2026-12-14 문서 작성 기준: 설정 경로·내부 링크·세 OS 구성의 문서 포함 선언을 확인합니다. 실제 이미지 생성/교체·앱 생성·빌드·설치·스토어 표시 검증은 별도이며 미수행입니다.
