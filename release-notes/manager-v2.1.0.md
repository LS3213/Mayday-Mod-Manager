# Mayday Mod Manager 2.1.0

[English](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/en.md) · [Türkçe](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/tr.md) · [简体中文](https://github.com/LS3213/Mayday-Mod-Manager) · [Русский](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/russian.md) · [Español](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/spanish.md) · [Português (Brasil)](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/brazilian.md) · [Deutsch](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/german.md) · [Français](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/french.md) · [日本語](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/japanese.md) · [한국어](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/koreana.md) · [Polski](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/polish.md)

适用于 Windows x64 的 Mayday Airways Steam 正式版 1.0（Build 27058145，Unity Mono）。

- 管理器跟随游戏设置即时切换，覆盖游戏支持的 11 种语言。
- 新增 `Mayday.Localization.GameLanguage`。模组和插件可以订阅统一通知，缺少游戏当前语言的译文时，回退到该模组自己的默认语言。
- 升级时请解压完整安装包，保留新增的 `UserLibs/Mayday.Localization.dll`。既有功能包和启停状态继续使用原目录。

**安装** · 退出游戏，解压 `Mayday-MOD-Manager-Full-2.1.0.zip` 到游戏目录，使 `version.dll` 与 `MaydayAirways.exe` 同级。启动后在「设置」旁打开「MOD 管理」。[完整安装说明](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/installation.md)

**开发者** · [语言 API 与 C# 示例](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/localization-api.md) · [Demo 模组迁移指南](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/demo-to-mono.md)

**验证** · 正式版副本实测全部 11 种语言、普通模组和早期插件的通知、回退及取消订阅。Windows 原生文件选择框的系统按钮仍随 Windows 语言显示。

## English

The manager follows all 11 game languages live. The shared localization API lets mods and plugins subscribe to language changes and choose their own fallback when a translation is unavailable.

Extract the full ZIP into the game folder. When upgrading, include the new `UserLibs/Mayday.Localization.dll`. Use the language links above for installation and API details.

[Interface screenshots](https://github.com/LS3213/Mayday-Mod-Manager#界面截图) · Download `SHA256SUMS.txt` to verify the installer.
