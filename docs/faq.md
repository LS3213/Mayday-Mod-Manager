# 常见问题

## 我该下载哪个文件？

使用 [2.2.0 Release](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0) 的 `Mayday-MOD-Manager-Full-2.2.0.zip` 安装管理器。功能模组的 `.maydaymod` 由游戏中的「添加 MOD」导入。详见 [安装步骤](installation.md)。

## 需要自行安装加载器或 .NET 6 吗？

安装包已提供 MelonLoader 0.7.3 的 Mono 组件，使用游戏的 Mono 环境，无需另装 .NET 6。首次启动也无需生成 IL2CPP 互操作程序集。

## 主菜单没有出现「MOD 管理」怎么办？

先检查 `version.dll` 与 `MaydayAirways.exe` 是否同级，且 `UserData/Loader.cfg` 的 `mono_bleeding_edge_environment_patches` 为 `true`。查看 `MelonLoader/Latest.log`，正常时会看到 `Game Type: MonoBleedingEdge` 及管理器版本。

## 启用后为什么没有立刻出现功能？

启用、关闭和删除都在重启后生效。新导入的包默认关闭。

## 管理器和模组的语言怎么切换？

从游戏设置切换语言，管理器会随之刷新。接入统一语言 API 的模组可按自身支持的语言同步切换，缺少译文时使用该模组的默认语言。开发者可查阅 [语言 API](localization-api.md)。

## Demo 模组或旧存档怎么处理？

Demo 模组使用 IL2CPP，正式版使用 Mono。请使用作者为正式版重新编译并验证的包。[迁移指南](demo-to-mono.md) 提供 API 和数据适配建议。正式版使用原生存档，旧 Demo 存档模组及其文档可在 [历史归档](../mods/mayday-save/README.md) 查阅。

## 怎样更新已有模组？

先下载新版包，再在「MOD 管理」中点击该模组旁的「更新」并选择文件。管理器会在游戏退出后安装新版，保留启停状态。2.2.0 的更新入口使用本地下载好的文件。手动安装的 DLL 仍由 MelonLoader 处理。[更新步骤](installation.md#更新已安装的模组)
