# Mayday 모드 관리자

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · **한국어** · [Polski](polish.md)

Windows x64용 Mayday Airways Steam 정식 버전(Unity Mono)의 모드를 설치하고 관리합니다. 2.2.0은 게임 1.0, Steam 빌드 27058145에서 검증했습니다. MelonLoader 0.7.3이 포함되며 Mono 환경 패치는 기본 활성화되어 있습니다.

**[2.2.0 설치 패키지 다운로드](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [릴리스 노트와 체크섬](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## 설치

1. 게임을 종료합니다. Steam에서 Mayday Airways → 관리 → 로컬 파일 보기를 엽니다.
2. 릴리스 ZIP을 해당 폴더에 풀어 `version.dll`이 `MaydayAirways.exe`와 같은 폴더에 있도록 합니다. 기존 `UserData/Loader.cfg`는 백업하고, 설정을 병합할 때 `mono_bleeding_edge_environment_patches = true`를 유지합니다.
3. Steam에서 게임을 시작하고 **설정** 아래의 **모드 관리자**를 엽니다. **모드 추가**에서 정식 버전용 `.maydaymod` 또는 `.zip`을 선택합니다.
4. 새로 가져온 패키지는 비활성 상태입니다. 패키지를 활성화하고 게임을 다시 시작합니다. 비활성화와 삭제도 다시 시작하면 적용됩니다.

새 패키지를 내려받으세요. 설치된 모드 옆의 **업데이트**에서 파일을 선택한 뒤 **종료할 때 업데이트** 또는 **업데이트 후 재시작**을 선택하세요. 모드의 활성화 상태는 유지됩니다. 재시작하기 전에 게임을 저장하세요.

## 게임 언어와 모드 API

관리자는 게임 언어를 즉시 따라갑니다. 모드에서 같은 기능을 사용하려면 컴파일할 때 `UserLibs/Mayday.Localization.dll`을 참조하고 관리자 2.1.0 이상이 필요하다고 명시하세요. 실행 시 DLL은 관리자가 제공합니다.

- `Mayday.Localization.GameLanguage`의 `CurrentLanguage`, `IsReady`, 읽기 전용 `AvailableLanguages`를 사용하세요.
- Unity 메인 스레드에서 `Subscribe(...)`를 호출하세요. 먼저 로드되는 플러그인은 언어가 준비되면 처음 알림을 받습니다. 이미 준비된 경우 현재 언어를 즉시 받습니다. 모드나 화면을 닫을 때 `Dispose()`를 호출하세요.
- `ResolveLanguage(supportedLanguages, defaultLanguage)`에 모드가 실제로 제공하는 언어를 넘기세요. 영어와 중국어 간체만 지원하는 모드는 게임이 일본어일 때 영어를 기본값으로 쓸 수 있습니다.

[모드 및 플러그인용 C# 예제](../../examples/localization/LanguageExample.cs)

## 데모 모드 이전

정식 버전의 `MaydayAirways_Data/Managed/`와 `MelonLoader/net35/MelonLoader.dll`을 참조해 다시 빌드하세요. IL2CPP 래퍼를 관리형 타입으로 교체하고 Harmony 대상, UI 경로, 멀티플레이를 다시 확인하세요. 패키지 ID를 유지하면서 버전을 올리고 깨끗한 복사본에서 가져오기와 다시 시작을 테스트하세요. 정식 버전의 내장 저장 기능을 사용하고 이전 저장 파일은 백업해 두세요.

[패키지 형식](../package-format.md) · [데모 보관소](../../mods/README.md)

## 스크린샷

![샘플 패키지가 표시된 Mayday 모드 관리자](../../assets/screenshots/manager-en.png)

정식 버전에서 샘플 패키지를 불러온 2.1.0 관리 화면입니다.

문제를 알릴 때는 Steam 빌드, 관리자와 모드 버전, 개인 Steam 정보를 제거한 `MelonLoader/Latest.log`의 관련 부분을 포함하세요. [문제 신고](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

제작자 lansi · QQ 그룹 974731412
