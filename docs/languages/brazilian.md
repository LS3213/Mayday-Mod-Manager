# Gerenciador de mods do Mayday

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · **Português (Brasil)** · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Instale e gerencie mods para a versão completa de Mayday Airways no Steam em Windows x64 (Unity Mono). A versão 2.2.0 foi testada no jogo 1.0, compilação do Steam 27058145. Inclui MelonLoader 0.7.3 com o patch para o ambiente Mono ativado.

**[Baixar o instalador 2.2.0](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Notas da versão e soma de verificação](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Instalação

1. Feche o jogo. No Steam, abra Mayday Airways → Gerenciar → Explorar arquivos locais.
2. Extraia o ZIP da versão nessa pasta, deixando `version.dll` ao lado de `MaydayAirways.exe`. Faça uma cópia de `UserData/Loader.cfg` se já existir e preserve `mono_bleeding_edge_environment_patches = true` ao mesclar a configuração.
3. Abra o jogo pelo Steam e acesse **Gerenciador de mods** abaixo de **Configurações**. Use **Adicionar mod** para selecionar um `.maydaymod` ou `.zip` feito para a versão completa.
4. Os pacotes importados começam desativados. Ative o pacote e reinicie o jogo. A desativação e a exclusão também são aplicadas ao reiniciar.

Baixe o pacote novo. Clique em **Atualizar** ao lado do mod instalado, escolha o arquivo e selecione **Atualizar ao sair** ou **Atualizar e reiniciar**. O mod mantém seu estado de ativação. Salve o jogo antes de reiniciar.

## Idioma do jogo e API para mods

O gerenciador acompanha o idioma do jogo imediatamente. Para receber as mesmas alterações no seu mod, referencie `UserLibs/Mayday.Localization.dll` na compilação e indique que ele requer o gerenciador 2.1.0 ou posterior. A DLL é fornecida pelo gerenciador em execução.

- Use `Mayday.Localization.GameLanguage` para consultar `CurrentLanguage`, `IsReady` e a lista somente leitura `AvailableLanguages`.
- Chame `Subscribe(...)` na thread principal do Unity. Plugins carregados cedo recebem a primeira chamada quando o idioma estiver pronto. Se já estiver pronto, a chamada é imediata. Use `Dispose()` ao fechar o mod ou sua interface.
- Passe os idiomas disponíveis em `ResolveLanguage(supportedLanguages, defaultLanguage)`. Um mod com inglês e chinês simplificado pode manter inglês como idioma padrão quando o jogo estiver em japonês.

[Exemplo em C# para mods e plugins](../../examples/localization/LanguageExample.cs)

## Migração de mods da demo

Recompile com os assemblies da versão completa em `MaydayAirways_Data/Managed/` e `MelonLoader/net35/MelonLoader.dll`. Troque os wrappers IL2CPP pelos tipos gerenciados correspondentes e teste novamente os alvos do Harmony, a interface e o multijogador. Preserve o ID do pacote, aumente a versão e teste a importação e a reinicialização em uma cópia limpa. Use o sistema de salvamento do próprio jogo e guarde cópias dos arquivos antigos.

[Formato dos pacotes](../package-format.md) · [Arquivo da demo](../../mods/README.md)

## Capturas de tela

![Gerenciador de mods do Mayday com um pacote de exemplo](../../assets/screenshots/manager-en.png)

Painel da versão 2.1.0 no jogo completo com um pacote de exemplo carregado.

Para pedir ajuda, informe a compilação do Steam, as versões do gerenciador e do mod e o trecho de `MelonLoader/Latest.log` sem dados pessoais do Steam. [Relatar problema](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Autor lansi · Grupo QQ 974731412
