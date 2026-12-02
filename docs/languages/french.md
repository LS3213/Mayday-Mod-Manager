# Gestionnaire de mods Mayday

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · [Español](spanish.md) · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · **Français** · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Installez et gérez les mods pour la version complète de Mayday Airways sur Steam, sous Windows x64 (Unity Mono). La version 2.2.0 a été testée sur le jeu 1.0, build Steam 27058145. MelonLoader 0.7.3 est inclus et le correctif d’environnement Mono est activé.

**[Télécharger le programme d’installation 2.2.0](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Notes de version et somme de contrôle](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Installation

1. Fermez le jeu. Dans Steam, ouvrez Mayday Airways → Gérer → Parcourir les fichiers locaux.
2. Extrayez le ZIP de la version dans ce dossier. `version.dll` doit être à côté de `MaydayAirways.exe`. Sauvegardez `UserData/Loader.cfg` s’il existe déjà et conservez `mono_bleeding_edge_environment_patches = true` en fusionnant les réglages.
3. Lancez le jeu depuis Steam. Ouvrez **Gestion des mods** sous **Paramètres**. Utilisez **Ajouter un mod** pour sélectionner un `.maydaymod` ou un `.zip` prévu pour la version complète.
4. Les paquets importés sont initialement désactivés. Activez le paquet et relancez le jeu. La désactivation et la suppression prennent aussi effet au redémarrage.

Téléchargez le nouveau paquet. Cliquez sur **Mettre à jour** à côté du mod installé, choisissez le fichier, puis sélectionnez **Mettre à jour en quittant** ou **Mettre à jour et relancer**. Le mod conserve son état d’activation. Sauvegardez votre partie avant de relancer le jeu.

## Langue du jeu et API des mods

Le gestionnaire adopte immédiatement la langue du jeu. Pour recevoir les mêmes changements dans votre mod, ajoutez `UserLibs/Mayday.Localization.dll` à vos références de compilation et indiquez qu’il faut le gestionnaire 2.1.0 ou ultérieur. Le gestionnaire fournit la DLL à l’exécution.

- Utilisez `Mayday.Localization.GameLanguage` pour lire `CurrentLanguage`, `IsReady` et la liste en lecture seule `AvailableLanguages`.
- Appelez `Subscribe(...)` sur le thread principal d’Unity. Un plugin chargé tôt reçoit le premier appel quand la langue est prête. Si elle est déjà prête, l’appel est immédiat. Appelez `Dispose()` quand votre mod ou son interface se ferme.
- Passez les langues du mod à `ResolveLanguage(supportedLanguages, defaultLanguage)`. Un mod disponible en anglais et en chinois simplifié peut utiliser l’anglais comme langue de repli lorsque le jeu passe en japonais.

[Exemple C# pour mods et plugins](../../examples/localization/LanguageExample.cs)

## Porter des mods de la démo

Recompilez avec les assemblies de la version complète dans `MaydayAirways_Data/Managed/` et `MelonLoader/net35/MelonLoader.dll`. Remplacez les wrappers IL2CPP par leurs équivalents managés. Vérifiez à nouveau les cibles Harmony, l’interface et le multijoueur. Gardez l’identifiant du paquet, augmentez sa version et testez l’importation et le redémarrage sur une copie propre. Utilisez les sauvegardes intégrées au jeu et conservez une copie des anciens fichiers.

[Format des paquets](../package-format.md) · [Archives de la démo](../../mods/README.md)

## Captures d’écran

![Gestionnaire de mods Mayday avec un paquet d’exemple](../../assets/screenshots/manager-en.png)

Interface 2.1.0 dans la version complète, avec un paquet d’exemple chargé.

Pour signaler un problème, indiquez le build Steam et les versions du gestionnaire et du mod. Joignez les lignes utiles de `MelonLoader/Latest.log` sans données Steam personnelles. [Signaler un problème](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Par lansi · groupe QQ 974731412
