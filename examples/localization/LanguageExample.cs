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
