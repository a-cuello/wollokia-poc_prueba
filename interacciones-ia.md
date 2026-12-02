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
