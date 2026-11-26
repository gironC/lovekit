# Módulos

## Entrada

El módulo está disponible como `e.input`. Las acciones se asocian con una o
varias teclas:

```lua
e.input.bind('jump', {'space', 'w'})

function Player:update(dt)
  if e.input.wasPressed('jump') then
    self:jump()
  end

  if e.input.isDown('jump') then
    -- la tecla asociada sigue presionada
  end
end
```

- `bind(action, keys)`: registra las teclas de una acción.
- `wasPressed(action)`: verdadero durante la actualización en que se presionó.
- `wasReleased(action)`: verdadero durante la actualización en que se soltó.
- `isDown(action)`: verdadero mientras alguna tecla asociada esté presionada.

`keys` es una lista de nombres de teclas de LÖVE. Los estados de “presionada”
y “soltada” se limpian al final de cada `e:update(dt)`; consulta estas acciones
desde `update`.

## Temporizadores

`e.timer` es una instancia del administrador de temporizadores. Los tiempos
están en segundos y cada tarea necesita un identificador único activo:

```lua
e.timer:after('show-hint', 2, function()
  self.showHint = true
end)

e.timer:every('blink', 0.5, function()
  self.visible = not self.visible
end)
```

| Método | Descripción |
| --- | --- |
| `after(id, seconds, callback)` | Ejecuta una vez al alcanzar el tiempo. |
| `every(id, seconds, callback)` | Repite la tarea cada intervalo. |
| `exists(id)` | Indica si el identificador está ocupado. |
| `cancel(id)` | Cancela la tarea y devuelve `true` si existía. |
| `reset(id)` | Reinicia su contador. |
| `pause(id)` / `resume(id)` | Pausa o reanuda la tarea. |
| `clear()` | Elimina todas las tareas. |

Si ya hay una tarea con el mismo identificador, `after` y `every` no agregan
otra. `reset`, `pause` y `resume` devuelven `false` cuando el identificador no
existe.

## Assets

Los assets se cargan desde `game/assets/` y se acceden a través de `e.assets`:

```lua
e.assets.loadImage('hero', 'hero.png')
local heroImage = e.assets.image('hero')

e.assets.loadAudio('music', 'music.ogg', 'stream')
e.assets.play('music')
e.assets.volume('music', 0.5)
e.assets.pitch('music', 1.1)
```

- `loadImage(id, filename)` y `image(id)` cargan y obtienen imágenes.
- `loadAudio(id, filename, audioType)` y `audio(id)` hacen lo mismo para audio.
- `audioType` se pasa a `love.audio.newSource`, normalmente `'static'` o
  `'stream'`.
- `play(id)` detiene la fuente y luego la reproduce desde el inicio.
- `volume(id, value)` y `pitch(id, value)` ajustan la fuente.
- `clear()` vacía los registros de imágenes, audio y videos.

Los identificadores son claves elegidas por el juego; el nombre del archivo
incluye la extensión.

## Colisiones y hitboxes

`e.collider.check(a, b)` realiza una comprobación AABB entre dos tablas con
`x`, `y`, `w` y `h`:

```lua
if e.collider.check(player, enemy) then
  -- hay intersección
end
```

Los bordes que solo se tocan no cuentan como colisión. Para una hitbox con
offset:

```lua
local Hitbox = require('lovekit.modules.hitbox')
local hitbox = Hitbox:new(x, y, width, height, offsetX, offsetY)

hitbox:update(player.x, player.y)
if hitbox:checkCollision(enemy) then
  -- hay intersección
end
```

`Hitbox:update(x, y, w, h)` mueve la hitbox aplicando sus offsets; `w` y `h`
son opcionales. `hitbox:draw()` dibuja el contorno para depuración.

## Sprites y animaciones

```lua
local Sprites = require('lovekit.modules.sprites')
local image = e.assets.image('hero')
local animations = {
  {name = 'idle', frames = 4, delay = 0.15, loop = true}
}

local sprite = Sprites:new(image, 1, 4, 32, 32, animations)

function Player:update(dt)
  sprite:update(dt)
end

function Player:draw()
  sprite:draw(self.x, self.y)
end
```

El constructor recibe la imagen, filas, columnas, ancho y alto de cada cuadro y
la lista de animaciones. Cada animación tiene `name`, `frames`, `delay`,
`loop` y, opcionalmente, `nextAnim`. Los cuadros de una animación se leen de
la fila correspondiente en el orden de la lista. Para una animación no
repetitiva, define un `nextAnim` que exista si debe continuar con otra
animación.

Otros métodos: `change(name)` cambia la animación y `reset()` reinicia el
cuadro y el contador. `draw(x, y, r, sx, sy, px, py)` acepta los parámetros de
dibujo de `love.graphics.draw` después del quad.

## Colores hexadecimales y tablas

Estos módulos se importan directamente:

```lua
local HexColors = require('lovekit.modules.hexcolors')
love.graphics.setColor(HexColors.hexColor('#04dcba'))

local Tables = require('lovekit.modules.tables')
local index = Tables.findValue({'a', 'b', 'c'}, 'b')
local objectIndex = Tables.findObjectValue(
  {{id = 10}, {id = 20}},
  'id',
  20
)
```

`hexColor` acepta `#RRGGBB` y `#RRGGBBAA`; devuelve componentes rojo, verde,
azul y alfa normalizados entre `0` y `1` (alfa `1` si se omite).

`findValue(items, value, order)` busca un valor; `findObjectValue(items, prop,
value, order)` busca una tabla por una propiedad. Con `order = 'a'` recorren de
principio a fin; con cualquier otro valor recorren al revés. Devuelven el
índice encontrado o `0` si no hay coincidencia.
