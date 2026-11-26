# Escenas, cámara y transiciones

## Ciclo de vida de las escenas

El gestor carga las escenas con `require('game.scenes.' .. nombre)`. Cada
archivo debe devolver una tabla con los métodos que necesite:

| Método | Cuándo se llama |
| --- | --- |
| `enter()` | Al activar la escena inicial o al entrar en una nueva escena. |
| `leave()` | Justo antes de abandonar la escena actual. |
| `update(dt)` | En cada actualización del juego. |
| `draw()` | Durante el dibujo de mundo, con la transformación de cámara. |
| `drawUI()` | Durante el dibujo de interfaz, sin el desplazamiento de cámara. |
| `keypressed(key, scancode, isrepeat)` | Al presionar una tecla, si no hay transición activa. |
| `keyreleased(key, scancode)` | Al soltar una tecla, si no hay transición activa. |
| `mousepressed(x, y, button, istouch, presses)` | Al presionar un botón del mouse, si no hay transición activa. |
| `mousereleased(x, y, button, istouch, presses)` | Al soltar un botón del mouse, si no hay transición activa. |

Los métodos se llaman con la escena como `self`. Los eventos de mouse se
reenvían con las coordenadas recibidas de LÖVE; no se convierten
automáticamente a coordenadas del mundo.

Para iniciar el juego:

```lua
e.state:setFirstScene('title')
```

Para pedir un cambio desde una escena:

```lua
e.state:change('game')
```

El cambio se realiza mediante la transición configurada. Mientras la
transición está activa, los eventos de teclado y mouse no se envían a la
escena; `update` continúa ejecutándose.

## Cámara y resolución lógica

Al iniciar, LöveKit crea una cámara con `width` y `height` de `e:start`.
Al redimensionar la ventana, `e:resize(width, height)` actualiza la escala y
centra el área lógica.

- `draw()` usa la cámara y es adecuado para el mundo del juego.
- `drawUI()` mantiene la escala lógica, pero no aplica el desplazamiento de
  seguimiento de la cámara.
- `e.camera:getWidth()`, `getHeight()` y `getDimensions()` devuelven las
  dimensiones lógicas.
- La cámara limita el dibujo al área de juego.

Seguimiento:

```lua
e.camera:setTarget(player)
e.camera:setSmooth(true, 0.15)
```

El objeto objetivo debe tener `x` e `y`. Esas coordenadas se colocan en el
centro de la vista. El argumento `time` controla el suavizado; usa un valor
positivo cuando `smooth` sea `true`. Para dejar de seguir a un objetivo, asigna
`e.camera.target = nil`.

`e.camera.mouseX` y `e.camera.mouseY` contienen la posición del mouse en
coordenadas lógicas (y, si hay objetivo, convertidas al mundo). Fuera del área
de juego ambas vuelven a `0`.

## Transiciones

Configura una transición en la llamada a `e:start`:

```lua
e:start({
  width = 400,
  height = 300,
  transition = {
    mode = 'fade',
    duration = 0.4
  }
})
```

Modos implementados:

| `mode` | Efecto |
| --- | --- |
| `'none'` | Sin efecto visual. |
| `'fade'` | Fundido negro; puede usar una imagen en vez del rectángulo negro. |
| `'slideR'` | Una cubierta entra desde la izquierda y sale hacia la derecha. |
| `'slideL'` | Una cubierta entra desde la derecha y sale hacia la izquierda. |
| `'anim'` | Reproduce una animación de entrada y otra de salida. |

`duration` se expresa en segundos. Para usar una imagen como cubierta en los
modos `fade`, `slideR` o `slideL`, indica su nombre y extensión; se buscará en
`game/assets/`:

```lua
transition = {
  mode = 'fade',
  duration = 0.4,
  imageName = 'wipe',
  imageType = '.png'
}
```

La imagen se dibuja en su tamaño original. Para `anim`, el código crea una
animación de dos filas por `frames` columnas, con cada cuadro del tamaño de la
resolución lógica. Proporciona `imageName`, `imageType`, `frames` y una
`duration` positiva; la imagen debe tener el spritesheet correspondiente.
