# Documentación de LöveKit

LöveKit es un pequeño framework construido sobre LÖVE. Esta documentación
describe las funciones que están implementadas actualmente en el proyecto.

## Guías

- [Inicio rápido](getting-started.md): inicialización, ciclo de LÖVE y primera escena.
- [Escenas y transiciones](core.md): ciclo de vida de escenas, cambio de escena y cámara.
- [Módulos](modules.md): referencia de entrada, temporizadores, assets, sprites y utilidades.
- [CLI](cli.md): generadores de escenas y entidades.

## Estructura del proyecto

```text
main.lua                  -- conecta los callbacks de LÖVE con LöveKit
conf.lua                  -- configuración de la ventana y LÖVE
lovekit/
  core/                   -- núcleo, escenas y transiciones
  modules/                -- módulos auxiliares del framework
  docs/                   -- esta documentación
cli/                      -- comandos para generar archivos
game/
  assets/                 -- imágenes y audio del juego
  entities/               -- entidades del juego
  scenes/                 -- escenas cargadas por el gestor de estados
```

## Requisitos y alcance

- El proyecto está configurado para LÖVE 11.5.
- Las rutas de escenas y assets se resuelven desde la raíz del proyecto.
- La CLI genera esqueletos de archivos; no es un gestor de entidades ni un empaquetador.
- Esta documentación refleja la implementación actual. Los módulos que aún no
  están conectados al núcleo se importan directamente con `require`.
