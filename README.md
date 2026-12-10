# haxe-opencode-test

Proyecto de prueba de **HaxeFlixel** creado desde OpenCode.

## Requisitos

- [Haxe 4.3.x](https://haxe.org/) (incluye haxelib)
- Librerías (se instalan una sola vez):

```sh
haxelib install flixel
haxelib install lime
haxelib install openfl
```

## Compilar y ejecutar (ventana de escritorio)

```sh
haxelib run lime test windows
```

## Estructura

```
project.xml      → configuración del proyecto Lime/OpenFL
source/Main.hx   → punto de entrada, crea el FlxGame
source/PlayState.hx → primer estado con texto en pantalla
```
