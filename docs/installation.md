# 安装与升级

适用于 Windows x64 的 Mayday Airways Steam 正式版。管理器 2.2.0 的验证基线为游戏 1.0（Build 27058145，Unity Mono）。

## 安装管理器

1. 退出游戏。在 Steam 中右键 **Mayday Airways**，选择「管理 → 浏览本地文件」。
2. 从 [2.2.0 Release](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0) 下载附件 `Mayday-MOD-Manager-Full-2.2.0.zip`。将包内文件解压到刚打开的目录，使 `version.dll` 和 `MaydayPackageUpdater.exe` 与 `MaydayAirways.exe` 在同一级。
3. 从 Steam 启动，在主菜单「设置」下方、「退出」上方打开「MOD 管理」。如已有其他加载器，先备份同名文件和 `UserData/Loader.cfg`，保留一套加载环境。

包内提供 MelonLoader 0.7.3 所需的 Mono 组件。保持 `UserData/Loader.cfg` 中的 `mono_bleeding_edge_environment_patches = true`、`disable_subfolder_load = false` 和 `disable_subfolder_manifest = false`。

## 安装与管理功能模组

在「MOD 管理 → 添加 MOD」选取为正式版制作的 `.maydaymod` 或 `.zip`。新包默认关闭。使用该条目的「启用」「关闭」或「删除」，重启游戏后生效。界面同时显示本次实际加载状态和下一次启动的状态。手动放入加载器目录的 DLL 由 MelonLoader 处理。

## 更新已安装的模组

1. 下载新版 `.maydaymod` 或 `.zip`，打开「MOD 管理」，点击对应模组旁的「更新」并选中文件。更新包需要和旧包使用同一个模组 ID。
2. 选择「退出游戏时更新」可继续游戏，等退出后再安装。也可以先用游戏自带的存档功能保存进度，再选择「更新并重启」，安装成功后由 Steam 重新打开游戏。
3. 更新会保留启用或停用状态。每次退出可完成一个更新，旧包备份保存在 `UserData/MaydayPackageUpdate/history/`。若更新失败，可查看 `UserData/MaydayPackageUpdate/Latest.log`。

## 升级或停用

- 从 2.1.1 升级时，先退出游戏，覆盖 `Mods/Mayday.PackageManager.dll`，并将新版包里的 `MaydayPackageUpdater.exe` 放到与 `MaydayAirways.exe` 同一级。
- 从更早的正式版管理器升级时，退出游戏并解压完整的新版安装包。已导入的包及状态位于 `Mods/MaydayPkg.<id>/`。如有自定义加载器配置，备份后逐项合并，并检查上述三个配置项。
- 因游戏更新出现异常时，可在退出游戏后把安装包放入的 `version.dll` 移到游戏目录外，再正常从 Steam 启动。此操作会停用加载器。
- 旧 Demo 模组须按 [开发者迁移指南](demo-to-mono.md) 适配后再导入。正式版使用原生存档功能。

## 日志

默认隐藏控制台。日志位于 `MelonLoader/Latest.log`，设置 `hide_console = false` 可在下次启动时显示控制台。反馈请附游戏 Build、管理器版本、模组版本及去除个人信息后的日志。
