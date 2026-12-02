# Mayday 模组管理器

[English](docs/languages/en.md) · [Türkçe](docs/languages/tr.md) · **简体中文** · [Русский](docs/languages/russian.md) · [Español](docs/languages/spanish.md) · [Português (Brasil)](docs/languages/brazilian.md) · [Deutsch](docs/languages/german.md) · [Français](docs/languages/french.md) · [日本語](docs/languages/japanese.md) · [한국어](docs/languages/koreana.md) · [Polski](docs/languages/polish.md)

**在 Mayday Airways Steam 正式版里安装、启用、停用和更新模组。**

作者 **lansi** · QQ 交流群 **974731412**

适用于 **Windows x64**。2.2.0 已在 Steam 正式版 1.0（Build 27058145，Unity Mono）验证。管理器覆盖游戏支持的 11 种语言，跟随游戏设置即时切换。项目由社区维护，与游戏开发者无隶属关系。

## 下载与安装

**[下载正式版管理器 2.2.0](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [版本说明](release-notes/manager-v2.2.0.md) · [所有发布](https://github.com/LS3213/Mayday-Mod-Manager/releases)

1. 退出游戏，在 Steam 中打开 Mayday Airways 的游戏目录。
2. 解压 Release 附件 `Mayday-MOD-Manager-Full-2.2.0.zip`，使 `version.dll` 和 `MaydayPackageUpdater.exe` 与 `MaydayAirways.exe` 同级。包内自带 MelonLoader 0.7.3 和 Mono 运行环境补丁。
3. 从 Steam 启动游戏，在主菜单「设置」下方、「退出」上方打开 **MOD 管理**。用「添加 MOD」选择为正式版制作的 `.maydaymod` 或 `.zip`，启用后重启游戏。关闭和删除也在重启后生效。

已有加载器、需要升级或启动后找不到入口时，请看 [安装与升级](docs/installation.md) 和 [常见问题](docs/faq.md)。

更新已安装的模组时，下载新版包，在该模组旁点「更新」并选中下载的文件。可以等下次退出时安装，也可以先存档再选「更新并重启」。更新会保留启停状态。

## 模组开发

- [统一语言 API](docs/localization-api.md) · [C# 示例](examples/localization/LanguageExample.cs)。订阅游戏语言，并按模组自己支持的语言和默认语言回退。
- [Demo IL2CPP 模组迁移到正式版 Mono](docs/demo-to-mono.md)，含最小加载探针、常见 API 对照、数据迁移建议和验收清单。
- [v1 包结构及限制](docs/package-format.md) · [清单示例](examples/example-flight/manifest.json) · [模组收录与反馈](CONTRIBUTING.md)。

## 界面截图

![2.1.1 主菜单中的 MOD 管理按钮，位于设置与退出之间](assets/screenshots/manager-menu-2.1.1.png)

| 简体中文 | English |
| --- | --- |
| ![正式版管理器简体中文界面，已加载示例模组](assets/screenshots/manager-schinese.png) | ![English Mod Manager panel with a sample mod loaded](assets/screenshots/manager-en.png) |

中英文管理面板截图来自 2.1.0 测试副本，列表中是用于演示的语言 API 示例模组。

## 历史发布

正式版自带存档。旧版 Demo 管理器及存档模组作为历史发布保留，适用范围见 [模组目录与归档](mods/README.md)。

报告问题时请提供游戏 Build、管理器和模组版本及复现步骤。分享 `MelonLoader/Latest.log` 前请去除 Steam 标识和本机个人路径。[提交 Issue](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose) · [第三方说明](THIRD_PARTY_NOTICES.md)
