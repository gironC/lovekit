# CLI: generar escenas y entidades

Los comandos se ejecutan desde la raíz del proyecto, donde están las carpetas
`cli/` y `game/`. Se necesita un intérprete de Lua disponible como comando
`lua`:

```sh
lua cli/main.lua create-scene credits
lua cli/main.lua create-entity player
```

En Windows, usa el mismo comando desde PowerShell o CMD si `lua` está en
`PATH`.

## `create-scene`

```sh
lua cli/main.lua create-scene credits
```

Crea `game/scenes/credits.lua` usando `cli/templates/scene.lua`. El nombre del
módulo empieza con mayúscula (`Credits`) y el archivo se guarda con el nombre
indicado.

## `create-entity`

```sh
lua cli/main.lua create-entity player
```

Crea `game/entities/player.lua` usando `cli/templates/entity.lua`. El
generador crea un esqueleto con constructor, `update` y `draw`; no registra ni
instancia automáticamente la entidad en una escena.

## Consideraciones

- Ejecuta los comandos desde la raíz del proyecto, porque las rutas de las
  plantillas y del destino son relativas al directorio actual.
- Proporciona el nombre sin extensión.
- Los archivos de destino se abren en modo escritura; si ya existe uno con el
  mismo nombre, su contenido se reemplaza. Comprueba el destino antes de usar
  el comando.
- Los directorios `game/scenes/` y `game/entities/` deben existir.
