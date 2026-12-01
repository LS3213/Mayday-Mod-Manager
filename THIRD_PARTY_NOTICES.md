# 第三方组件与发布说明

本项目由社区维护。Mayday Airways 的游戏程序和资源归各自权利人所有。

## 正式版管理器 2.0.1

安装包包含官方 MelonLoader 0.7.3 Windows x64 发布包中的 Mono 组件，二进制与上游一致。管理器提供自己的 `UserData/Loader.cfg`，默认启用加载器内置的 Mono 环境补丁。上游包及 SHA-256 见 [MelonLoader 0.7.3](https://github.com/LavaGang/MelonLoader/releases/tag/v0.7.3)。

MelonLoader 的版权与 Apache License 2.0 文本随包提供，位于 `MelonLoader/Documentation/NOTICE.txt` 和 `MelonLoader/Documentation/LICENSE.md`。Harmony、Mono.Cecil、Newtonsoft.Json 等随加载器分发的组件遵循各自许可证。

## 历史发布

Demo 管理器 1.2.6 随附 .NET 6.0.36 运行时和 IL2CPP 组件，其修改及许可说明见 [1.2.6 历史 Release](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v1.2.6)。历史退出等待调整的脚本保留在 `scripts/PatchLoaderQuit.ps1`。

## 自有内容

管理器与历史存档模组作者为 lansi，QQ 交流群为 974731412。本仓库提供分发附件、发布说明及模组适配文档。自有模组的授权以作者明确声明为准。
