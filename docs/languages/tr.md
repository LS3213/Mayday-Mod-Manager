# Mayday Mod Yöneticisi

[English](en.md) · **Türkçe** · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Windows x64 üzerinde Mayday Airways’in Steam tam sürümü (Unity Mono) için modları kurup yönetin. 2.2.0, oyunun 1.0 sürümünde (Steam yapı numarası 27058145) test edildi. Pakette MelonLoader 0.7.3 bulunur ve Mono ortam yaması etkindir.

**[2.2.0 kurulum paketini indir](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Sürüm notları ve sağlama toplamı](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Kurulum

1. Oyunu kapatın. Steam’de Mayday Airways → Yönet → Yerel dosyalara göz at yolunu açın.
2. Sürüm ZIP dosyasını `version.dll` ile `MaydayAirways.exe` aynı dizinde olacak şekilde açın. Mevcut `UserData/Loader.cfg` dosyasını yedekleyin ve ayarları birleştirirken `mono_bleeding_edge_environment_patches = true` değerini koruyun.
3. Oyunu Steam’den başlatıp **Ayarlar** altındaki **Mod Yöneticisi**’ni açın. **Mod Ekle** ile tam sürüm için hazırlanmış bir `.maydaymod` veya `.zip` seçin.
4. Yeni paketler kapalı olarak eklenir. Paketi etkinleştirip oyunu yeniden başlatın. Kapatma ve silme de yeniden başlatınca uygulanır.

Yeni paketi indirin. Yüklü modun yanındaki **Güncelle** düğmesine basıp dosyayı seçin. Ardından **Çıkışta güncelle** veya **Güncelle ve yeniden başlat** seçeneğini kullanın. Modun etkinlik durumu korunur. Yeniden başlatmadan önce oyununuzu kaydedin.

## Oyun dili ve mod API’si

Yönetici dil ayarını oyunla birlikte anında değiştirir. Modunuz için derleme sırasında `UserLibs/Mayday.Localization.dll` referansını ekleyin ve 2.1.0 veya daha yeni yöneticiyi gereksinim olarak belirtin. DLL çalışma sırasında yönetici tarafından sağlanır.

- `Mayday.Localization.GameLanguage` üzerinden `CurrentLanguage`, `IsReady` ve salt okunur `AvailableLanguages` değerlerini kullanın.
- Unity ana iş parçacığında `Subscribe(...)` çağırın. Erken yüklenen eklentiler ilk bildirimi dil hazır olunca alır. Daha sonra abone olanlar mevcut dili hemen alır. Mod veya arayüz kapanınca aboneliği `Dispose()` ile sonlandırın.
- `ResolveLanguage(supportedLanguages, defaultLanguage)` çağrısına modun sağladığı dilleri verin. Örneğin İngilizce ve Basitleştirilmiş Çince bilen bir mod, oyun Japonca olduğunda İngilizceye dönebilir.

[Mod ve eklentiler için C# örneği](../../examples/localization/LanguageExample.cs)

## Demo modlarını taşıma

Tam sürümdeki `MaydayAirways_Data/Managed/` derlemeleri ve `MelonLoader/net35/MelonLoader.dll` ile yeniden derleyin. IL2CPP sarmalayıcılarını yönetilen karşılıklarıyla değiştirin. Harmony hedeflerini, arayüzü ve çok oyunculu davranışı tekrar test edin. Paket kimliğini koruyup sürümü artırın. Temiz bir tam sürüm kopyasında içe aktarma ve yeniden başlatmayı doğrulayın. Oyunun kayıt özelliğini kullanın ve eski kayıtları yedek olarak saklayın.

[Paket biçimi](../package-format.md) · [Demo arşivi](../../mods/README.md)

## Ekran görüntüleri

![Örnek paketli Mayday Mod Yöneticisi](../../assets/screenshots/manager-en.png)

Tam oyunda çalışan 2.1.0 paneli. Yüklü paket bir örnektir.

Destek için Steam yapı numarasını, yönetici ve mod sürümlerini ve kişisel Steam bilgileri çıkarılmış `MelonLoader/Latest.log` satırlarını ekleyin. [Sorun bildir](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Yazar lansi · QQ grubu 974731412
