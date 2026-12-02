# 从 Demo IL2CPP 迁移到正式版 Mono

适用于把已有 Mayday Airways Demo 模组移植到 Windows x64 正式版的作者。以 Steam 正式版 1.0（Build 27058145）、Unity 6000.3.26f1 和 MelonLoader 0.7.3 为验证基线。后续游戏更新时，请用对应版本的程序集重新核对接口。

## 重新建立编译引用

1. 从旧项目创建正式版移植分支，保留旧版源码、发布包、配置及测试存档样本。
2. 安装正式版管理器，引用正式版 `MaydayAirways_Data/Managed/Assembly-CSharp.dll`、项目实际使用的 Unity/TMP 模块和 `MelonLoader/net35/MelonLoader.dll`。若用 Harmony，引用安装包的 `MelonLoader/net35/0Harmony.dll`。游戏 DLL 只参与编译。
3. 移除旧 `Il2CppAssemblies`、`Il2CppInterop.Runtime`、`Il2Cppmscorlib` 和旧 `MelonLoader/net6` 引用。检查主 DLL 与所有 `Plugins`、`UserLibs` 依赖，确保它们能在游戏的 Mono 环境运行。卸掉针对 .NET 6+ CoreCLR 的依赖或换成兼容版本。可以先用正式版安装包内 `MelonLoader/Dependencies/MonoBleedingEdgePatches` 里的 Mono 框架程序集编译最小探针。
4. 先验证一个最小的 `MelonMod`。正式版管理器会检查 DLL 的运行时引用并拒绝常见的 IL2CPP 或 .NET Core 产物。导入通过后，仍需实际启动验证游戏 API 和功能。

```csharp
using MelonLoader;

[assembly: MelonInfo(typeof(MonoProbe), "Mayday Mono Probe", "0.1.0", "Mod Author")]
[assembly: MelonGame("Lyngo Games", "Mayday Airways")]
[assembly: MelonPlatformDomain(MelonPlatformDomainAttribute.CompatibleDomains.MONO)]

public sealed class MonoProbe : MelonMod
{
    public override void OnInitializeMelon()
    {
        LoggerInstance.Msg("Mono probe initialized");
    }
}
```

输出程序集命名为 `MonoProbe.dll`。启用、重启后在 `MelonLoader/Latest.log` 找到初始化消息，再开始迁移实际功能。

## 分批移植功能

| Demo 中的写法 | 正式版的处理 |
| --- | --- |
| `Il2CppMayday.UI`、`Il2CppTMPro`、`Il2CppSystem.Action` | 从正式版元数据确认实际类型。管理器移植中对应的是 `Mayday.UI`、`TMPro`、`System.Action`。 |
| `DelegateSupport.ConvertDelegate`、`Il2CppType.Of<T>()`、IL2CPP `Cast<T>()` | 改用 CLR 委托、泛型 `AddComponent<T>()` 或 `typeof(T)`，以及普通 C# 转型。 |
| IL2CPP 容器、字段访问器、注入组件及互操作对象 | 按正式版方法签名更换为原生托管类型。需要继承 Unity 组件时，先在游戏里测创建和销毁生命周期。 |
| Harmony 补丁、反射字段、原生菜单路径 | 逐项核对类型、参数、访问级别、触发时机及场景层级。正式版主菜单的按钮层级已经变过。关键目标缺失时，停用对应功能并在日志写出目标名称和已验证游戏版本。 |
| 联机消息、玩家标识及房主状态 | 重新确认消息注册和主客机职责。若支持混合安装，验证未安装、版本不同、重连和断开场景，并在发布说明列出实际测试组合。 |

先迁移计算与配置，再迁移菜单、场景和联机集成。对依赖游戏内部接口的功能，保留一份旧目标、正式版目标、验证场景的对照表。

需要跟随游戏语言的模组可以接入管理器 2.1.0 的 [统一语言 API](localization-api.md)，按实际提供的译文和默认语言选择回退。

## 玩家数据和存档

正式版内置存档。原 Demo 存档模组 0.6.55 是历史发布，其 JSON 和正式版原生存档没有经过格式迁移验证。请让玩家保留旧档备份，并使用游戏内置功能创建正式版存档。旧档文件应避免覆盖正式版存档槽。

如果你的模组有自己的设置或进度，保持独立数据目录和显式格式版本。需要编写转换器时，先读取旧数据的副本，校验游戏版本、字段和 ID 映射，再写入新的模组数据位置。提供转换预览或清晰的错误提示，保留原文件，重复运行应有可预期的结果。涉及原生存档的功能需单独验证正式版存读档和联机流程。

## 打包和验收

1. 保持原包 ID，提升模组版本，并在发布说明中写明正式版游戏 Build、管理器版本、已适配功能及限制。继续使用 [v1 包结构](package-format.md)，放入重新编译的程序集和必要依赖。
2. 用干净的正式版副本导入包，核对默认关闭、启用后冷启动、关闭后冷启动、删除后重启、重新导入。验证依赖都能从对应目录加载。
3. 按模组功能测试主菜单、场景切换、退出、读档及单人／联机，保存去除个人信息的日志。旧包升级时，先备份模组数据，再移除旧包、重启、导入新版并验证。

完成后可按 [收录说明](../CONTRIBUTING.md) 提交版本说明、下载链接和测试范围。
