# Mayday 模组语言 API

从正式版管理器 2.1.0 开始，模组和插件可以通过 `UserLibs/Mayday.Localization.dll` 读取有效游戏语言并订阅切换事件。把这份 DLL 加为编译引用，发布功能包时由管理器统一提供。发布说明中请标明需要管理器 2.1.0 或更高版本。

## 读取和订阅

命名空间为 `Mayday.Localization`，入口为静态类 `GameLanguage`。

| 成员 | 用途 |
| --- | --- |
| `IsReady` | 游戏语言初始化完成后为 `true`。早期插件可先订阅，等第一次通知。 |
| `CurrentLanguage` | 游戏当前的语言 ID。第一次初始化前预设为 `en`。 |
| `AvailableLanguages` | 游戏提供的语言 ID，只读，完成初始化后可用。 |
| `Subscribe(Action<string>)` | 就绪时立即通知当前语言，随后通知每次切换。返回值调用 `Dispose()` 后停止通知。 |
| `ResolveLanguage(supportedLanguages, defaultLanguage)` | 在模组支持列表中查找游戏当前语言，匹配忽略大小写。游戏语言尚未就绪或模组没有该语言时，返回模组自己的默认语言。 |

请在 Unity 主线程读取和订阅，例如在 `OnInitializeMelon` 中订阅，在 `OnDeinitializeMelon` 或界面销毁时释放。通知在游戏处理语言切换后的更新帧触发。一个模组的回调抛出异常时，管理器将记录日志并继续通知其他模组。

此游戏版本提供以下 ID。请在翻译表中使用游戏 ID，例如使用 `schinese` 表示简体中文，使用 `brazilian` 表示巴西葡萄牙语。

| 游戏语言 | ID |
| --- | --- |
| 英语 | `en` |
| 土耳其语 | `tr` |
| 简体中文 | `schinese` |
| 俄语 | `russian` |
| 西班牙语 | `spanish` |
| 巴西葡萄牙语 | `brazilian` |
| 德语 | `german` |
| 法语 | `french` |
| 日语 | `japanese` |
| 韩语 | `koreana` |
| 波兰语 | `polish` |

## 只提供部分语言的模组

下面的最小示例只提供英文和简体中文。游戏切到日语等未提供的语言时，模组使用英文。回调抛出的异常会记录到加载器日志。实际模组可用同一回调刷新自己的 UI，或在打开界面时读取解析后的语言。

```csharp
using System;
using Mayday.Localization;
using MelonLoader;

[assembly: MelonInfo(typeof(LanguageExample), "Mayday Language Example", "0.1.0", "Mod Author")]
[assembly: MelonGame("Lyngo Games", "Mayday Airways")]

public sealed class LanguageExample : MelonMod
{
    private static readonly string[] SupportedLanguages = { "en", "schinese" };
    private IDisposable subscription;

    public override void OnInitializeMelon()
    {
        subscription = GameLanguage.Subscribe(gameLanguage =>
        {
            string modLanguage = GameLanguage.ResolveLanguage(SupportedLanguages, "en");
            string heading = modLanguage == "schinese" ? "我的模组" : "My mod";
            LoggerInstance.Msg(gameLanguage + " → " + heading);
        });
    }

    public override void OnDeinitializeMelon()
    {
        subscription?.Dispose();
    }
}
```

如果当前语言有部分词条尚未翻译，可以从默认语言的词条表补齐。游戏语言是统一的，翻译、默认语言及数据迁移规则由各模组自己维护。

[C# 示例文件](../examples/localization/LanguageExample.cs) · [English guide](languages/en.md).
