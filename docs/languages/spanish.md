# Gestor de mods de Mayday

[English](en.md) · [Türkçe](tr.md) · [简体中文](../../README.md) · [Русский](russian.md) · **Español** · [Português (Brasil)](brazilian.md) · [Deutsch](german.md) · [Français](french.md) · [日本語](japanese.md) · [한국어](koreana.md) · [Polski](polish.md)

Instala y administra mods para la versión completa de Mayday Airways en Steam para Windows x64 (Unity Mono). La versión 2.2.0 se probó en el juego 1.0, compilación de Steam 27058145. Incluye MelonLoader 0.7.3 con el parche de entorno Mono activado.

**[Descargar el instalador 2.2.0](https://github.com/LS3213/Mayday-Mod-Manager/releases/download/manager-v2.2.0/Mayday-MOD-Manager-Full-2.2.0.zip)** · [Notas de la versión y suma de comprobación](https://github.com/LS3213/Mayday-Mod-Manager/releases/tag/manager-v2.2.0)

## Instalación

1. Cierra el juego. En Steam, abre Mayday Airways → Administrar → Ver archivos locales.
2. Extrae el ZIP de la publicación en esa carpeta. `version.dll` debe quedar junto a `MaydayAirways.exe`. Si ya tienes `UserData/Loader.cfg`, guarda una copia y conserva `mono_bleeding_edge_environment_patches = true` al combinar los ajustes.
3. Inicia el juego desde Steam y abre **Gestor de mods** debajo de **Ajustes**. Usa **Añadir mod** para elegir un `.maydaymod` o `.zip` preparado para la versión completa.
4. Los paquetes recién importados empiezan desactivados. Activa el paquete y reinicia el juego. La desactivación y la eliminación también se aplican al reiniciar.

Descarga el paquete nuevo. Pulsa **Actualizar** junto al mod instalado, elige el archivo y selecciona **Actualizar al salir** o **Actualizar y reiniciar**. Se conserva el estado del mod. Guarda la partida antes de reiniciar.

## Idioma del juego y API de mods

El gestor cambia de idioma junto con el juego. Añade `UserLibs/Mayday.Localization.dll` como referencia de compilación para tu mod e indica que requiere el gestor 2.1.0 o posterior. El gestor proporciona la DLL en tiempo de ejecución.

- Usa `Mayday.Localization.GameLanguage` para consultar `CurrentLanguage`, `IsReady` y la lista de solo lectura `AvailableLanguages`.
- Llama a `Subscribe(...)` en el hilo principal de Unity. Los plugins tempranos reciben la primera notificación cuando el idioma está listo. Los demás reciben el idioma actual de inmediato. Llama a `Dispose()` al cerrar el mod o su interfaz.
- Usa `ResolveLanguage(supportedLanguages, defaultLanguage)` con los idiomas que realmente incluye tu mod. Un mod que ofrece inglés y chino simplificado puede elegir el inglés como respaldo al cambiar el juego al japonés.

[Ejemplo en C# para mods y plugins](../../examples/localization/LanguageExample.cs)

## Migración de mods de la demo

Recompila con los ensamblados de `MaydayAirways_Data/Managed/` de la versión completa y `MelonLoader/net35/MelonLoader.dll`. Sustituye las envolturas IL2CPP por tipos administrados y comprueba los objetivos de Harmony, las rutas de interfaz y el multijugador. Conserva el ID del paquete, sube su versión y prueba la importación y el reinicio en una copia limpia. Usa el guardado integrado del juego y conserva copias de los archivos antiguos.

[Formato de paquetes](../package-format.md) · [Archivo de la demo](../../mods/README.md)

## Capturas de pantalla

![Gestor de mods de Mayday con un paquete de ejemplo](../../assets/screenshots/manager-en.png)

Panel 2.1.0 en la versión completa, con un paquete de ejemplo cargado.

Para pedir ayuda, incluye la compilación de Steam, las versiones del gestor y del mod, y las líneas relevantes de `MelonLoader/Latest.log` sin datos personales de Steam. [Informar de un problema](https://github.com/LS3213/Mayday-Mod-Manager/issues/new/choose)

Autor lansi · Grupo de QQ 974731412
