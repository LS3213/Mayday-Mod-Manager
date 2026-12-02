# Menedżer modów Mayday

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · **Polski**

Instaluj i zarządzaj modami dla pełnej wersji Mayday Airways na Steamie w systemie Windows x64 (Unity Mono). Wersję 2.2.0 sprawdzono z grą 1.0, kompilacja Steam 27058145. Pakiet zawiera MelonLoader 0.7.3 z włączoną poprawką środowiska Mono.

**[Pobierz instalator 2.2.0](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Informacje o wydaniu i suma kontrolna](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Instalacja

1. Zamknij grę. Na Steamie otwórz Mayday Airways → Zarządzaj → Przeglądaj pliki lokalne.
2. Rozpakuj ZIP z wydania do tego folderu, aby `version.dll` znalazł się obok `MaydayAirways.exe`. Zrób kopię istniejącego `UserData/Loader.cfg` i zachowaj `mono_bleeding_edge_environment_patches = true` podczas scalania ustawień.
3. Uruchom grę przez Steam i otwórz **Menedżer modów** pod pozycją **Ustawienia**. Wybierz **Dodaj mod**, aby wskazać plik `.maydaymod` lub `.zip` dla pełnej wersji gry.
4. Zaimportowane pakiety są początkowo wyłączone. Włącz pakiet i uruchom grę ponownie. Wyłączenie i usunięcie też następuje po ponownym uruchomieniu.

Pobierz nową paczkę. Kliknij **Aktualizuj** obok zainstalowanego moda, wybierz plik, a następnie **Aktualizuj przy wyjściu** lub **Aktualizuj i uruchom ponownie**. Stan włączenia moda zostanie zachowany. Zapisz grę przed ponownym uruchomieniem.

## Język gry i API dla modów

Menedżer od razu przełącza się na język gry. Podczas kompilacji moda dodaj odwołanie do `UserLibs/Mayday.Localization.dll` i wskaż menedżer 2.1.0 lub nowszy jako wymaganie. Menedżer dostarcza DLL przy uruchomieniu.

- Używaj `Mayday.Localization.GameLanguage` do odczytu `CurrentLanguage`, `IsReady` oraz listy tylko do odczytu `AvailableLanguages`.
- Wywołaj `Subscribe(...)` w głównym wątku Unity. Wcześnie ładowana wtyczka dostanie pierwsze powiadomienie po przygotowaniu języka. Jeżeli język jest gotowy, powiadomienie przyjdzie od razu. Wywołaj `Dispose()` po zamknięciu moda lub interfejsu.
- Podaj języki moda w `ResolveLanguage(supportedLanguages, defaultLanguage)`. Mod z angielskim i uproszczonym chińskim może użyć angielskiego jako języka zastępczego po przełączeniu gry na japoński.

[Przykład C# dla modów i wtyczek](../../examples/localization/LanguageExample.cs)

## Przenoszenie modów z dema

Skompiluj mod z użyciem zestawów pełnej gry z `MaydayAirways_Data/Managed/` i `MelonLoader/net35/MelonLoader.dll`. Zastąp otoczki IL2CPP typami zarządzanymi. Sprawdź od nowa cele Harmony, ścieżki interfejsu i tryb wieloosobowy. Zachowaj identyfikator pakietu, zwiększ wersję i przetestuj import oraz restart na czystej kopii gry. Używaj wbudowanych zapisów pełnej wersji i zachowaj kopie starych plików.

[Format pakietu](../package-format.md) · [Archiwum dema](../../mods/README.md)

## Zrzuty ekranu

![Menedżer modów Mayday z przykładowym pakietem](../../assets/screenshots/manager-en.png)

Panel 2.1.0 w pełnej wersji gry z wczytanym przykładowym pakietem.

W zgłoszeniu podaj kompilację Steam, wersje menedżera i moda oraz właściwe wiersze `MelonLoader/Latest.log` bez osobistych danych Steam. [Zgłoś problem](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Autor lansi · grupa QQ 974731412
