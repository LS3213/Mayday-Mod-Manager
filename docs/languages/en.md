# Mayday Mod Manager

**English** · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Install and manage mods for the Steam full release of Mayday Airways on Windows x64 (Unity Mono). Version 2.2.0 was tested on game 1.0, Steam Build 27058145. It bundles MelonLoader 0.7.3 with the Mono environment patch enabled.

**[Download the 2.2.0 installer](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Release notes and checksum](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Installation

1. Close the game. In Steam, open Mayday Airways → Manage → Browse local files.
2. Extract the release ZIP into that folder so `version.dll` sits beside `MaydayAirways.exe`. Back up an existing `UserData/Loader.cfg` before merging settings. Keep `mono_bleeding_edge_environment_patches = true`.
3. Start from Steam and open **Mod Manager** below **Settings**. Use **Add Mod** to select a `.maydaymod` or `.zip` built for the full release.
4. Newly imported packages start disabled. Enable a package and restart the game. Disabling and deleting also take effect on restart.

Download the new package. Select **Update** next to the installed mod, choose the file, then select **Update when I quit** or **Update and restart**. The mod keeps its enabled or disabled state. Save your game before restarting.

To upgrade from 2.1.1, close the game, replace `Mods/Mayday.PackageManager.dll`, and put `MaydayPackageUpdater.exe` next to `MaydayAirways.exe`.

## Game language and mod API

The manager follows the game’s language immediately. To give a mod the same behavior, reference `UserLibs/Mayday.Localization.dll` at build time and declare manager 2.1.0 or later as a requirement. The manager supplies the DLL at runtime.

- Use `Mayday.Localization.GameLanguage`. Read `CurrentLanguage`, `IsReady` and the read-only `AvailableLanguages` list.
- Call `Subscribe(...)` on the Unity main thread. An early plugin receives the first callback when the game language is ready. Later subscribers receive the current language right away. Dispose the returned subscription when the mod or UI closes.
- Use `ResolveLanguage(supportedLanguages, defaultLanguage)` with the languages your mod actually ships. A mod with English and Simplified Chinese can fall back to English when the game switches to Japanese. Individual missing strings can use the mod’s default language too.

[C# example for mods and plugins](../../examples/localization/LanguageExample.cs)

## Porting Demo mods

Rebuild against the full game’s `MaydayAirways_Data/Managed/` assemblies and `MelonLoader/net35/MelonLoader.dll`. Replace IL2CPP wrappers with their managed equivalents and recheck Harmony targets, UI paths and multiplayer behavior. Keep the package ID, bump the version, and test import and restart with a clean copy of the full game. Use the full game’s built-in save system and keep old save files as backups.

[Package format](../package-format.md) · [Demo archive](../../mods/README.md)

## Screenshots

![Mayday Mod Manager with a sample package](../../assets/screenshots/manager-en.png)

The 2.1.0 panel in the full game, with a sample package loaded.

For support, include the Steam Build, manager and mod versions, and the relevant lines of `MelonLoader/Latest.log` with personal Steam details removed. [Report an issue](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

By lansi · QQ group 974731412
