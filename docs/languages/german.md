# Mayday Mod-Manager

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · **Deutsch** · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Installiere und verwalte Mods für die Steam-Vollversion von Mayday Airways unter Windows x64 (Unity Mono). Version 2.2.0 wurde mit Spielversion 1.0 und Steam-Build 27058145 getestet. MelonLoader 0.7.3 ist enthalten, der Mono-Umgebungspatch ist aktiviert.

**[Installationspaket 2.2.0 herunterladen](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Versionshinweise und Prüfsumme](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Installation

1. Beende das Spiel. Öffne in Steam Mayday Airways → Verwalten → Lokale Dateien durchsuchen.
2. Entpacke das Release-ZIP in diesen Ordner. `version.dll` muss neben `MaydayAirways.exe` liegen. Sichere eine vorhandene `UserData/Loader.cfg` und behalte beim Zusammenführen `mono_bleeding_edge_environment_patches = true` bei.
3. Starte das Spiel über Steam. Öffne den **Mod-Manager** unter **Einstellungen** und wähle über **Mod hinzufügen** ein `.maydaymod`- oder `.zip`-Paket für die Vollversion aus.
4. Importierte Pakete sind zunächst deaktiviert. Aktiviere ein Paket und starte das Spiel neu. Deaktivieren und Löschen werden ebenfalls nach einem Neustart wirksam.

Lade das neue Paket herunter. Wähle neben dem installierten Mod **Aktualisieren** und dann die Datei aus. Wähle anschließend **Beim Beenden aktualisieren** oder **Aktualisieren und neu starten**. Der Aktivierungsstatus des Mods bleibt erhalten. Speichere vor dem Neustart deinen Spielstand.

## Spielsprache und Mod-API

Der Manager übernimmt Sprachwechsel aus dem Spiel sofort. Für eigene Mods binde `UserLibs/Mayday.Localization.dll` als Kompilierreferenz ein und gib Mod-Manager 2.1.0 oder neuer als Voraussetzung an. Zur Laufzeit stellt der Manager die DLL bereit.

- Verwende `Mayday.Localization.GameLanguage` mit `CurrentLanguage`, `IsReady` und der schreibgeschützten Liste `AvailableLanguages`.
- Rufe `Subscribe(...)` im Unity-Hauptthread auf. Früh geladene Plugins werden benachrichtigt, sobald die Sprache bereitsteht. Ist sie bereits verfügbar, kommt die erste Meldung sofort. Beende das Abonnement beim Schließen der Mod oder Oberfläche mit `Dispose()`.
- Übergib die vorhandenen Sprachen an `ResolveLanguage(supportedLanguages, defaultLanguage)`. Eine Mod mit englischer und vereinfachter chinesischer Übersetzung kann bei japanischer Spielsprache auf Englisch zurückfallen.

[C#-Beispiel für Mods und Plugins](../../examples/localization/LanguageExample.cs)

## Demo-Mods portieren

Kompiliere mit den Assemblies der Vollversion aus `MaydayAirways_Data/Managed/` und `MelonLoader/net35/MelonLoader.dll`. Ersetze IL2CPP-Wrapper durch verwaltete Typen. Prüfe Harmony-Ziele, UI-Pfade und Mehrspieler-Verhalten erneut. Behalte die Paket-ID, erhöhe die Version und teste Import und Neustart in einer sauberen Spielkopie. Verwende die Speicherfunktion der Vollversion und bewahre alte Spielstände als Sicherung auf.

[Paketformat](../package-format.md) · [Demo-Archiv](../../mods/README.md)

## Screenshots

![Mayday Mod-Manager mit einem Beispielpaket](../../assets/screenshots/manager-en.png)

Das 2.1.0-Fenster in der Vollversion mit geladenem Beispielpaket.

Gib bei Problemen den Steam-Build, die Manager- und Mod-Version sowie relevante Zeilen aus `MelonLoader/Latest.log` an. Entferne persönliche Steam-Daten. [Problem melden](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Von lansi · QQ-Gruppe 974731412
