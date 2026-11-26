# Inicio rápido

## Inicializar LöveKit

El punto de entrada de LÖVE es `main.lua`. LöveKit necesita conocer la
resolución lógica del juego; la cámara ajusta esa resolución a la ventana,
conservando la proporción y centrando el área de juego.

```lua
local e = require('lovekit.core.main')

function love.load()
  e:start({
    width = 400,
    height = 300
  })

  e.state:setFirstScene('title')
end

function love.update(dt)
  e:update(dt)
end

function love.draw()
  e:draw()
end

function love.resize(width, height)
  e:resize(width, height)
end

function love.keypressed(key, scancode, isrepeat)
  e:keypressed(key, scancode, isrepeat)
end

function love.keyreleased(key, scancode)
  e:keyreleased(key, scancode)
end

function love.mousepressed(x, y, button, istouch, presses)
  e:mousepressed(x, y, button, istouch, presses)
end

function love.mousereleased(x, y, button, istouch, presses)
  e:mousereleased(x, y, button, istouch, presses)
end
```

Los callbacks de teclado y mouse son opcionales si el juego no los necesita.
Los callbacks que sí se definan deben reenviar los eventos a LöveKit para que
el gestor de estados y el módulo de entrada los reciban.

`e:start` acepta `width` y `height`. Si se omiten, usa una resolución lógica de
800 × 600. La ventana física se configura por separado en `conf.lua`.

## Crear la primera escena

Las escenas viven en `game/scenes/` y deben devolver una tabla. El nombre que
se pasa a `setFirstScene` es el nombre del archivo sin extensión:

```text
game/scenes/title.lua  ->  e.state:setFirstScene('title')
```

Ejemplo mínimo:

```lua
local Title = {}

function Title:enter()
end

function Title:update(dt)
end

function Title:draw()
  love.graphics.print('Hola, LöveKit', 20, 20)
end

return Title
```

Las escenas pueden implementar también `leave`, `drawUI`, `keypressed`,
`keyreleased`, `mousepressed` y `mousereleased`. Consulta
[Escenas y transiciones](core.md) para conocer cuándo se llama cada función.

## Acceder al framework desde una escena

El acceso a `e` depende de cómo se declare en `main.lua`. Si se asigna sin
`local`, como en el `main.lua` del proyecto, `e` es global y las escenas pueden
usarla directamente:

```lua
function Title:keypressed(key)
  if key == 'return' then
    e.state:change('game')
  end
end
```

Si `main.lua` declara `e` como local, esa variable no será visible en las
escenas. En ese caso, una escena puede requerir el módulo principal:

```lua
local e = require('lovekit.core.main')
```

Lua almacena en caché los módulos requeridos, así que esto devuelve la misma
tabla de LöveKit que se inicializó en `main.lua`, no una instancia nueva.
