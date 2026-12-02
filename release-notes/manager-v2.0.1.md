# Mayday 模组管理器 2.0.1

本版面向 Windows x64 的 Mayday Airways Steam 正式版 1.0（Build 27058145，Unity Mono）。

## 更新内容

- 管理器针对正式版 Mono 环境构建，并接入正式版主菜单的「MOD 管理」入口。
- 安装包使用官方 MelonLoader 0.7.3 的 Windows x64 Mono 组件，并默认启用 Mono 兼容补丁。
- 支持导入 `.maydaymod` 或 `.zip`，启用、关闭、删除均在重启后生效。导入器会拦截具有常见 IL2CPP 或 .NET Core 引用的旧模组。
- 正式版存档使用游戏自带功能。旧 Demo 存档模组的历史发布可从仓库归档入口查阅。

## 安装

退出游戏，将 `Mayday-MOD-Manager-Full-2.0.1.zip` 解压到 **Mayday Airways** 游戏根目录，使 `version.dll` 与 `MaydayAirways.exe` 同级。从 Steam 启动后，在主菜单的「设置」旁打开「MOD 管理」。详见 [2.0.1 安装与升级](https://github.com/LS3213/Mayday-Mod-Manager/blob/de78460bfc04abbd40f6e7fccd856a073ac2d75a/docs/installation.md)。

如果你是模组开发者，请参阅 [Demo 模组迁移指南](../docs/demo-to-mono.md)，按正式版程序集重新编译和核对功能。

## 验证范围

在正式版副本中验证了管理器注册、菜单入口、包导入、启用后冷启动加载、关闭后冷启动停用，以及拒绝旧 Demo 存档模组。测试前后的正式版存档哈希一致。Windows 文件选择器和删除确认框未完成桌面点选验证。
