# Mayday 模组管理器

**为 Mayday Airways Steam 正式版提供统一的模组安装、启停和打包规范。**

作者 **lansi** · QQ 交流群 **974731412**

适用于 **Windows x64**。2.0.1 已在 Steam 正式版 1.0（Build 27058145，Unity Mono）验证。项目由社区维护，与游戏开发者无隶属关系。

## 下载与安装

**[下载正式版管理器 2.0.1](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.0.1/Mayday-MOD-Manager-Full-2.0.1.zip)** · [版本说明](release-notes/manager-v2.0.1.md) · [所有发布](https://github.com/LS3213/Mayday-Mod-Manager/releases)

1. 退出游戏，在 Steam 中打开 Mayday Airways 的游戏目录。
2. 解压 Release 附件 `Mayday-MOD-Manager-Full-2.0.1.zip`，使 `version.dll` 与 `MaydayAirways.exe` 同级。包内自带 MelonLoader 0.7.3 和 Mono 运行环境补丁。
3. 从 Steam 启动游戏，在主菜单「设置」旁打开 **MOD 管理**。用「添加 MOD」选择为正式版制作的 `.maydaymod` 或 `.zip`，启用后重启游戏。关闭和删除也在重启后生效。

已有加载器、需要升级或启动后找不到入口时，请看 [安装与升级](docs/installation.md) 和 [常见问题](docs/faq.md)。

## 模组开发

- [Demo IL2CPP 模组迁移到正式版 Mono](docs/demo-to-mono.md)，含最小加载探针、常见 API 对照、数据迁移建议和验收清单。
- [v1 包结构及限制](docs/package-format.md) · [清单示例](examples/example-flight/manifest.json) · [模组收录与反馈](CONTRIBUTING.md)。

## 历史发布

正式版自带存档。旧版 Demo 管理器及存档模组作为历史发布保留，适用范围见 [模组目录与归档](mods/README.md)。

报告问题时请提供游戏 Build、管理器和模组版本及复现步骤。分享 `MelonLoader/Latest.log` 前请去除 Steam 标识和本机个人路径。[提交 Issue](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose) · [第三方说明](THIRD_PARTY_NOTICES.md)
