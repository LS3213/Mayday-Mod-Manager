# Mayday MOD 管理

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · **日本語** · [한국어](koreana.md) · [Polski](polish.md)

Windows x64 向けの Steam 製品版 Mayday Airways（Unity Mono）を対象とした MOD 管理ツールです。2.2.0 はゲーム 1.0（Steam ビルド 27058145）で検証済みです。MelonLoader 0.7.3 が同梱され、Mono 環境パッチは有効になっています。

**[2.2.0 インストールパッケージをダウンロード](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [リリースノートとチェックサム](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## インストール

1. ゲームを終了し、Steam の Mayday Airways → 管理 → ローカルファイルを閲覧を開きます。
2. リリースの ZIP をそのフォルダーへ展開し、`version.dll` と `MaydayAirways.exe` を同じ階層に置きます。既存の `UserData/Loader.cfg` はバックアップし、設定を統合する場合は `mono_bleeding_edge_environment_patches = true` を維持します。
3. Steam から起動し、メインメニューの **設定** の下にある **MOD 管理** を開きます。**MOD を追加** から製品版向けの `.maydaymod` または `.zip` を選びます。
4. 取り込んだパッケージは初期状態では無効です。有効にしてゲームを再起動します。無効化と削除も再起動後に反映されます。

新しいパッケージをダウンロードし、インストール済みの MOD の横にある **更新** を押してファイルを選択します。続いて **終了時に更新** または **更新して再起動** を選びます。MOD の有効・無効の状態は維持されます。再起動する前にゲームをセーブしてください。

## ゲーム言語と MOD 用 API

管理画面はゲームの言語切り替えにその場で追従します。MOD でも利用するには `UserLibs/Mayday.Localization.dll` をビルド時の参照に追加し、管理ツール 2.1.0 以降を必要条件として明記してください。実行時の DLL は管理ツールが提供します。

- `Mayday.Localization.GameLanguage` の `CurrentLanguage`、`IsReady`、読み取り専用の `AvailableLanguages` を使います。
- Unity のメインスレッドで `Subscribe(...)` を呼び出します。早期に読み込まれるプラグインには言語の初期化後に通知されます。初期化済みなら現在の言語がすぐに通知されます。MOD や画面を閉じる際に `Dispose()` を呼び出します。
- `ResolveLanguage(supportedLanguages, defaultLanguage)` に MOD が提供する言語を渡します。英語と簡体字中国語だけを提供する MOD では、ゲームを日本語にしても既定の英語を使えます。

[MOD とプラグイン向け C# サンプル](../../examples/localization/LanguageExample.cs)

## 体験版 MOD の移行

製品版の `MaydayAirways_Data/Managed/` と `MelonLoader/net35/MelonLoader.dll` を参照して再ビルドします。IL2CPP ラッパーをマネージド型に置き換え、Harmony の対象、UI の階層、マルチプレイの動作を再確認します。パッケージ ID は維持し、バージョンを上げてクリーンなゲームのコピーで取り込みと再起動を試してください。製品版ではゲーム内蔵のセーブ機能を使い、旧セーブはバックアップとして保管してください。

[パッケージ形式](../package-format.md) · [体験版のアーカイブ](../../mods/README.md)

## スクリーンショット

![サンプルパッケージを表示する Mayday MOD 管理](../../assets/screenshots/manager-en.png)

サンプルパッケージを読み込んだ製品版の 2.1.0 管理画面。

問題を報告する際は Steam ビルド、管理ツールと MOD のバージョン、個人情報を除いた `MelonLoader/Latest.log` の該当箇所を添えてください。 [問題を報告](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

作者 lansi · QQ グループ 974731412
