<!-- version: v0.1.1 -->
# Flutter Composer 변경 기록

현재 파일 구성을 v0.0.0의 새 Git 기준으로 시작합니다. 이후 변경은 최신순·커밋당 한 항목으로 기록합니다.

## 2026-12-15 — docs(android): Flutter 3.50.1 사용자 동작 확인 조합 기록

- 제품 앱 f26e743의 Flutter/Dart·AGP 내장 Kotlin·Gradle·Android API/Java 설정과 사용자 Android 정상 동작 보고를 공통 버전 기록에 보관합니다. NDK·Build-Tools·JDK 기록값과 실제 선택 미확인을 구분합니다.
- README·조립 안내·지침과 문서 포함 검사를 맞추며 Composer 기본 SDK·생성기·iOS 기준은 유지합니다.
- 검증: pull 소스 설정 대조·문서/diff 검사 수행. SDK 실행·생성·네이티브 빌드·기기 재검증은 미수행입니다.

## 2026-12-14 — docs(release): Dart 난독화와 심볼 보관 절차 반영

- 생성 앱의 Android/iOS 릴리스 명령에 난독화·심볼 분리 옵션을 반영하고 빌드별 백업·오류 복원·R8/keep 규칙 차이를 안내합니다.
- README·작업 지침·조립 문서와 세 OS 구성의 릴리스 안내 포함 검사를 맞추며 새 자동 빌드 도구나 네이티브 설정 패치는 추가하지 않습니다.
- 검증: compose_check의 세 OS 안내 포함·기능 소스 미포함, Dart 포맷·문서 링크·diff 검사 통과. 실제 앱 생성·릴리스 빌드·심볼 복원·기기 확인은 미수행입니다.

## 2026-12-14 — docs(app): 앱 아이콘과 표시 이름 수동 변경 안내

- 세 OS 구성에 공통 아이콘·라벨 안내를 포함하고 Android label/런처 리소스·iOS CFBundleDisplayName/AppIcon 절차와 식별자·서명 구분을 기록합니다.
- README·배포/조립 안내·작업 지침과 문서 포함 검사를 맞췄습니다.
- 검증: compose_check의 세 OS 문서 포함·기능 소스 미포함, 문서 링크·구성품 경로·diff 검사 통과. 앱 생성·이미지 교체·네이티브 빌드·기기 확인은 미수행입니다.

## 2026-12-05 — docs(structure): 화면 파일과 상태 소유 기준 추가

- Composer와 생성 앱 지침에 화면 파일 명명·별도 State 파일 규칙(`<feature>_state.dart`)·State 소유와 수명·외부 백엔드 연결 기준을 추가했습니다.
- 조립 검사와 diff를 확인했습니다. 앱 생성·네이티브 빌드·기기 실행은 미수행입니다.

## 2026-11-30 — feat(crc16): 재사용 CRC16-XMODEM 구성품 추가

- crc16 0.1.0에 순수 함수·독립 검사·직접 호출/버전 문서를 추가했습니다. 패키지·권한·DI 없이 수동 복사하고 빈 앱에는 설명서만 포함합니다.
- 수동 기능 목록과 순수 함수 메타데이터 안내·세 OS 구성의 유틸 소스 미포함 검사를 맞췄습니다.
- 검증: CRC 벡터/범위·소스 동일성·메타데이터/문서 링크·compose_check·Dart 포맷·diff 확인. 신규 앱 생성·Flutter 테스트·네이티브 빌드·실기기는 미수행입니다.

## 2026-11-30 — feat(base): 공통 앱과 빈 시작 화면 분리

- 기존 MobileApp·메인 DI·공식 Android/iOS 생성 구조를 유지하고 HomeScene에 빈 Scaffold·SafeArea 본문을 분리했습니다. 제품 권한·채널·업무 화면은 포함하지 않습니다.
- 생성 앱 안내와 세 OS 구성의 화면 연결 검사·위젯 검사 소스를 맞추고 StatelessWidget·StatefulWidget 화면 교체 예시를 문서에 추가했습니다. 기존 project 앱은 읽기 비교만 수행했습니다.
- 검증: compose_check의 세 OS 구성·문서·기능 미포함 검사 및 Dart 구문/포맷·diff 확인 통과. flutter_lints 해석 경고는 의존성 설치 없이 유지. 신규 앱 생성·Flutter 테스트·네이티브 빌드·실기기는 미수행입니다.

## 2026-11-24 — docs(android): JDK 설치·프로젝트 선택 절차 갱신

- Android Studio의 JDK 17 재사용 여부를 먼저 확인하고 macOS Homebrew, Windows Microsoft OpenJDK, Linux Temurin 설치·선택 안내를 맞춥니다.
- Android SDK 경로를 Windows 기본 위치로 수정하고 JDK 선택 확인을 Gradle Wrapper·Flutter 진단과 연결합니다.
- 검증: 문서 링크·코드 블록·diff 검사. 설치·Android 빌드는 미검증입니다.

## 2026-11-13 — feat(workspace): 선택 프로젝트의 VS Code 작업 영역 생성

- Dart workspace 명령으로 Composer와 선택한 프로젝트를 하나의 로컬 작업 영역으로 엽니다.
- 번호 선택·취소·교체 확인·링크 제외를 제공하며 기존 앱과 Git은 변경하지 않습니다.
- 검증: 임시 폴더 자체 검사·변경 Dart 정적 분석·diff 검사. 실제 VS Code 화면과 Windows 실행은 미검증입니다.

## 2026-11-13 — chore(repo): v0.0.0 초기 기준 생성

- Android·iOS·android-ios 빈 앱 생성과 main → app / DI 분리 구조를 초기 기준으로 보관합니다. 기능은 수동 추가하며 설치·권한·DI·버전 관리 문서를 포함합니다.
- 사용자 동작 확인 SDK/도구 조합을 유지하고 Windows 경로 처리·원본/반출 문서 연결·민감 정보 없는 실패 진단을 포함합니다.
- 기존 Git 이력을 제거하고 현재 파일의 최초 커밋·v0.0.0 태그로 시작합니다. project/의 앱·독립 Git은 제외하며 원격 연결·push는 수행하지 않습니다.
- 검증: 초기화 전 수행한 생성기/검사 코드 정적 컴파일·짧은 경로/진단 검사·임시 선언 렌더·버전 기준 보존·문서/설정 문법 검사 결과를 기록합니다. 실제 Windows 실행·새 앱 생성·전체 테스트·실기기·네이티브 빌드는 미수행입니다.
