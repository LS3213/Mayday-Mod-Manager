# Mayday 模组管理器 2.2.0

适用于 Windows x64 的 Mayday Airways Steam 正式版 1.0（Build 27058145，Unity Mono）。

- 已安装的模组旁新增「更新」。选中下载好的新版 `.maydaymod` 或 `.zip`，可选择「退出游戏时更新」或「更新并重启」。
- 管理器在游戏退出后替换模组，保留启停状态，并把旧包备份到 `UserData/MaydayPackageUpdate/history/`。使用「更新并重启」前请先保存游戏进度。
- 更新界面跟随游戏设置切换 11 种语言。本版本使用本地更新包，Nexus Mods 的在线检查与下载仍待接入。

已在正式版验证更新后载入新版模组并通过 Steam 重新启动。文件替换测试也验证了停用状态保留及更新中断后的恢复。

从 2.1.1 升级时，先退出游戏，覆盖 `Mods/Mayday.PackageManager.dll`，再将 `MaydayPackageUpdater.exe` 放到与 `MaydayAirways.exe` 同一级。[完整安装与更新说明](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/installation.md)

## English

- Select **Update** next to an installed mod and choose a newer `.maydaymod` or `.zip` file you have already downloaded. Choose **Update when I quit** or **Update and restart**.
- The manager replaces the mod after the game closes, keeps its enabled or disabled state, and backs up the old package in `UserData/MaydayPackageUpdate/history/`. Save your game before using **Update and restart**.
- The update screens follow all 11 game languages. This release uses local update files. Online version checks and downloads from Nexus Mods are planned separately.

To upgrade from 2.1.1, close the game, replace `Mods/Mayday.PackageManager.dll`, and place `MaydayPackageUpdater.exe` next to `MaydayAirways.exe`. [English installation guide](https://github.com/LS3213/Mayday-Mod-Manager/blob/main/docs/languages/en.md) · [All 11 languages](https://github.com/LS3213/Mayday-Mod-Manager)

Use `SHA256SUMS.txt` to verify the ZIP.
