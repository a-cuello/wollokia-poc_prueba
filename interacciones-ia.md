# Registro de interacciones con IA

- **Proyecto:** prueba-ia-pdep
- **Estudiante:** _(completar)_
- **Objetivo del experimento:** analizar cómo se usa la asistencia de IA en el aprendizaje de diseño de software.
- **Formato:** un turno por entrada, en orden cronológico.

---
<!-- student-interaction:turno-001-pedido-item manual -->
## Turno 001 — 2026-12-02T19:30:54-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> primero haz dentro de solucion.wlk una clase de pedido, que contega los siguientes atributos: distancia (const) itemsDePedido (variable, que sea por ahora una lista vacia). Luego una clase de Item

**Respuesta del agente:**

> Escribí en `solucion.wlk` lo que definiste hasta ahora:
> 
> - `class Pedido` con `const distancia` y `var itemsDePedido = []`.
> - `class Item` vacía, porque pediste crearla pero no definiste todavía sus atributos ni métodos.
> 
> ¿Qué querés definir ahora para `Item` en el próximo incremento? (Por ejemplo, algún atributo o método; indicame el nombre y lo que ya tengas decidido.)

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido (clase)
- Datos y relaciones: distancia (const), itemsDePedido (var, lista vacía inicial)
- Entidad: Item (clase, vacía por ahora)

**Código escrito:** sí

```wollok
class Pedido {
  const distancia
  var itemsDePedido = []
}

class Item {

}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-002-item-producto-stock manual -->
## Turno 002 — 2026-12-02T19:55:12-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> primero haz esto, a item agregale dos atrubutos constantes: cantidad y producto. el atributo variable stock agregalo dnetro de una clase nueva llamda producto. entonces el item le envia a producto la cantidad dentro de un mensaje: producto.hayStock(cantidad). en clase producto debe existir un metodo con ese mismo nombre, que cpn su atributo stock, evalua si la cantidad de productos soporta la cantidad solicitada

**Respuesta del agente:**

> Agregué en `solucion.wlk` lo que definiste:
> 
> - En `Item`: `const cantidad`, `const producto`, y `method esValido() = producto.hayStock(cantidad)`.
> - Nueva `class Producto` con `var stock` y `method hayStock(cantidad) = stock >= cantidad`, para evaluar si el stock soporta la cantidad solicitada.
> 
> ¿Qué querés definir en el próximo incremento?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Item (clase)
- Datos y relaciones: cantidad (const), producto (const)
- Mensajes/métodos: esValido() en Item, envía producto.hayStock(cantidad)
- Entidad: Producto (clase)
- Datos y relaciones: stock (var)
- Mensajes/métodos: hayStock(cantidad) en Producto, evalúa si el stock soporta la cantidad solicitada

**Código escrito:** sí

```wollok
class Item {
  const cantidad
  const producto

  method esValido() = producto.hayStock(cantidad)
}

class Producto {
  var stock

  method hayStock(cantidad) = stock >= cantidad
}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-003-validacionextra-subclases manual -->
## Turno 003 — 2026-12-02T20:04:40-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> agregale al metodo esValido, otra condicion llamada validacionExtra, un mensaje que se le envia a producto tambien. De preducto salen dos subclases Material y Herramienta

**Respuesta del agente:**

> Agregué en `solucion.wlk` lo que definiste:
> 
> - En `Item`, `esValido()` ahora también envía `producto.validacionExtra()`: `producto.hayStock(cantidad) && producto.validacionExtra()`.
> - En `Producto`, creé las subclases `Material` y `Herramienta` (vacías por ahora).
> 
> Para completar este incremento necesito una decisión: ¿cómo querés definir `validacionExtra()`? Indicame si va en `Producto`, en `Material`, en `Herramienta`, o en cuáles, y qué debe devolver/hacer en cada caso que ya tengas decidido.

**Decisiones de diseño tomadas por el estudiante:**

- Mensajes/métodos: esValido() en Item incluye otra condición con producto.validacionExtra()
- Entidad: Material (clase, subclase de Producto)
- Entidad: Herramienta (clase, subclase de Producto)
- Relación: Material y Herramienta heredan de Producto

**Código escrito:** sí

```wollok
method esValido() = producto.hayStock(cantidad) && producto.validacionExtra()

class Material inherits Producto {

}

class Herramienta inherits Producto {

}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-004-validacionextra-override manual -->
## Turno 004 — 2026-12-02T20:17:45-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> primero que el mensaje que le envia pedido al item, agregale de parametro el atributo distancia. validacionExtra dentro de producto es abstracto, para que cada subclase lo defina(aclaralo en un comentario dentro del metodo en la clase superior producto). En Esa validacion extra tiene como parametro la distancia que le llego de Pedido y la cantidad, que las envia. Dentro de herramienta agrega el metodo validacion extra, sobre escribelo y que se asegure que la distancia sea menor a 50km (puedes dejarlo como numero magico o almacenalo en un atributo {tu criterio.} sobreescribe el metodo tambien dentro de material y que se asegure que la cantidad sea igual o mayor a dos

**Respuesta del agente:**

> Agregué en `solucion.wlk` lo que definiste:
> 
> - `Pedido.puedeEntregarse()` ahora envía `item.esValido(distancia)`.
> - `Item.esValido(distancia)` envía `producto.validacionExtra(distancia, cantidad)`.
> - En `Producto` dejé `validacionExtra(distancia, cantidad)` con un comentario indicando que es abstracto y que cada subclase lo define.
> - En `Herramienta` sobreescribí `validacionExtra(distancia, cantidad)` para que verifique `distancia < 50` (dejé 50 como número mágico, criterio mío para el valor literal).
> - En `Material` sobreescribí `validacionExtra(distancia, cantidad)` para que verifique `cantidad >= 2`.
> 
> Nota: usé la forma de método con cuerpo/comentario en `Producto` para poder dejar el comentario; si querías otra forma concreta de “abstracto” en Wollok, decímelo y lo ajusto en el próximo incremento. ¿Qué querés definir ahora?

**Decisiones de diseño tomadas por el estudiante:**

- Mensajes/métodos: Pedido envía item.esValido(distancia); Item envía producto.validacionExtra(distancia, cantidad)
- Método: Producto.validacionExtra(distancia, cantidad) abstracto, cada subclase lo define (aclarado con comentario)
- Método: Herramienta.validacionExtra(distancia, cantidad) override, asegura distancia < 50km
- Método: Material.validacionExtra(distancia, cantidad) override, asegura cantidad >= 2
- Criterio del agente (detalle no de diseño del dominio): usar 50 como número mágico en Herramienta

**Código escrito:** sí

```wollok
method puedeEntregarse() = itemsDePedido.all({ item => item.esValido(distancia) })
method esValido(distancia) = producto.hayStock(cantidad) && producto.validacionExtra(distancia, cantidad)

method validacionExtra(distancia, cantidad) {
  // metodo abstracto: cada subclase lo define
}

override method validacionExtra(distancia, cantidad) = cantidad >= 2
override method validacionExtra(distancia, cantidad) = distancia < 50
```

**Verificación:** no aplica

---
