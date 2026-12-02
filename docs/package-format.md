# 正式版模组包格式 v1

本规范适用于正式版管理器 2.2.0，提供 MelonLoader 0.7.3 的 Mono 加载环境。模组作者引用正式版游戏程序集和 MelonLoader，独立发布自己的 DLL。旧 Demo 项目参阅 [迁移指南](demo-to-mono.md)。

## 包结构

`.maydaymod` 是改了扩展名的标准 ZIP。打开压缩包就应看到 `manifest.json`，不要再套外层目录。

```text
manifest.json
Mods/
  Example.FlightMod.dll
Plugins/
  Example.StartupPlugin.dll
UserLibs/
  Example.Common.dll
```

`Mods` 放 MelonMod，`Plugins` 放需要早期加载的 MelonPlugin，`UserLibs` 放包自己的依赖。只创建需要的目录；`Mods` 与 `Plugins` 至少有一个 DLL。不能把任意来源 ZIP 当成有效模组包。

## 清单

```json
{
  "schemaVersion": 1,
  "id": "example-flight",
  "name": "飞行扩展示例",
  "version": "1.0.0"
}
```

- `id` 以小写字母开头，长度 3～48，只使用小写字母、数字和连字符。更新同一个模组时保持 ID 不变，先确认不与已有包重复。
- `name` 为显示名称，`version` 是发布版本；DLL 的版本声明与发布说明应同步更新。
- 安装后存放在 `Mods/MaydayPkg.<id>/`。不要依赖自己总是在游戏根目录的 `Mods` 下。

## 依赖与资源

V1 接受三个目录内面向 Mono 的托管 DLL，文件名必须与程序集名一致。音频等资源请嵌入 DLL，模组自己的第三方依赖随包提供。管理器会拒绝常见 IL2CPP 或 .NET Core 程序集引用，同名依赖需由作者协调版本。

游戏 DLL 与 MelonLoader 仅参与编译。发布包应包含模组本身和运行所需的额外依赖。

使用 [统一语言 API](localization-api.md) 时，把管理器提供的 `UserLibs/Mayday.Localization.dll` 加为编译引用，并在版本说明标注需要管理器 2.1.0 或更高版本。该 DLL 由管理器统一提供。

每包最多 128 条 ZIP 条目，压缩后与解压后总大小均限制 256 MiB。

## 生命周期与数据位置

导入默认关闭，启用、关闭、删除均在重启后生效，没有运行中卸载。遵循加载器的正常初始化和退出流程，不要把安装时点击「启用」当成运行时初始化事件。

持久存档和配置请写入独立数据目录，避免放在包目录内。管理器删除一个包会删除它自己的目录，不会替作者迁移数据。管理器也不会为所有模组提供自动备份或数据格式迁移。

## 界面共存

需要游戏菜单入口时，使用游戏原生 UI 和按钮事件，避开原有按钮列及其他模组入口。自己的弹层负责拦截背后点击，关闭时恢复原界面，不直接改写管理器的面板。不要为了提供一个设置页再附带综合菜单外壳。

在发布说明里写清自己的操作入口，并验证与正式版原生菜单、存档入口共存。

## 发布

提供清晰的安装方法、适用游戏版本、依赖、已知限制、升级／卸载方法和作者信息。将模组包作为独立 Release 附件发布。新版沿用原模组 ID，建议按 `主版本.次版本.修订号` 递增 `version`。2.2.0 起，玩家可在已安装的模组旁点击「更新」，选中新版包后在退出游戏时完成替换。

参见 [示例目录](../examples/example-flight/README.md)、[模组收录](../CONTRIBUTING.md) 与 [发布约定](releasing.md)。
