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
<!-- student-interaction:turno-005-registrador manual -->
## Turno 005 — 2026-12-02T20:41:24-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> crea un nuevo objeto llamado registrador, el cual contiene una lista vacia dentro de un atributo variable: pedidosEntregados. Que registrador tenga un metodo para validarEntrega(pedido) el cual le envia como mensaje al pedido si es valido (metodo que ya existe) si es valido hace un self.registrarPedido y le envia a pedido un mensaje armarPedido(). si no es valido, que contemple el error y avise que el pedido no es valido. registrarPedido es un metodo dentro de registrador que simplemente agrega a la lista que tenia el pedido nuevo. Luego armarPedido lo que hace es que le avisa a cada item que descuenteStock. cada item recibe este mensaje y le manda a producto la cantiada a descontar. Es asi que cada producto descuenta de su stock la cantidad recibida. Para los metodos con nombres no definidos, declaralos tu  y que sean claros y descriptivos, sin exagerar. Agrega otro metodo dentro de regsitrar que se llame consultarPedidosEntregados y que muestre la lista de pedidos entregaos que tiene como atributo

**Respuesta del agente:**

> Agregué en `solucion.wlk` lo que definiste:
> 
> - `object registrador` con `var pedidosEntregados = []`.
> - `validarEntrega(pedido)`: si `pedido.puedeEntregarse()` hace `self.registrarPedido(pedido)` y `pedido.armarPedido()`; si no, usa `self.error("El pedido no es valido")`.
> - `registrarPedido(pedido)` agrega el pedido a `pedidosEntregados`.
> - `consultarPedidosEntregados()` devuelve la lista.
> - `Pedido.armarPedido()` envía `descontarStock()` a cada item.
> - `Item.descontarStock()` envía `producto.descontarStock(cantidad)`.
> - `Producto.descontarStock(cantidad)` descuenta la cantidad del `stock`.
> 
> Como me autorizaste a elegir nombres no definidos, usé `descontarStock` en `Item` y `Producto` por ser claros y descriptivos. Si querés otros nombres, decímelos y los cambio en el próximo incremento.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: registrador (objeto)
- Datos y relaciones: pedidosEntregados (var, lista vacía inicial)
- Métodos en registrador: validarEntrega(pedido), registrarPedido(pedido), consultarPedidosEntregados()
- Comportamiento: validarEntrega verifica pedido.puedeEntregarse(); si válido registra y arma pedido; si no, error "El pedido no es valido"
- Método: Pedido.armarPedido() indica a cada item descontar stock
- Método: Item descuenta stock enviando cantidad a producto; Producto descuenta cantidad recibida de su stock
- Nombres no definidos elegidos por el agente: descontarStock(cantidad) en Producto e Item.descontarStock()

**Código escrito:** sí

```wollok
object registrador {
  var pedidosEntregados = []

  method validarEntrega(pedido) {
    if (pedido.puedeEntregarse()) {
      self.registrarPedido(pedido)
      pedido.armarPedido()
    } else {
      self.error("El pedido no es valido")
    }
  }

  method registrarPedido(pedido) {
    pedidosEntregados.add(pedido)
  }

  method consultarPedidosEntregados() = pedidosEntregados
}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-006-precio-coordinador manual -->
## Turno 006 — 2026-12-02T21:02:17-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> mejor cambia armarPedido() por el nombre descontar items. Luego crea un metodo dentro de Pedido el cual sea precioTotal() este le envia a cada item calcularPrecio() y hace la suma total de todos los items. Alli cada item multiplica la cantidad por el precio de producto. producto recibe el mensaje de item y calcula: con su atributo definido constante su precioBase + un costo adicional. El costo adicional es un metodo abstracto dento de producto. este sera definido por cada subclase: herramientas no hace nada, materiales tiene su atributo valorKilometro y lo multiplica por los kilometros que le llegan por parametro. Agrega ademas una nueva sublase de producto que sea HerramientasElectronicas, que tienen su atributo de garantia y en costo adicional la multipliquen por 500. y cambiale el nombre de registrador a coordinador

**Respuesta del agente:**

> Hice los cambios que pediste en `solucion.wlk`:
>
> - Renombré `Pedido.armarPedido()` a `Pedido.descontarItems()` y actualicé `coordinador.validarEntrega(pedido)` para usarlo.
> - Agregué `Pedido.precioTotal()`, que suma `calcularPrecio(distancia)` de cada item.
> - Agregué `Item.calcularPrecio(distancia) = cantidad * producto.calcularPrecio(distancia)`.
> - En `Producto` agregué `const precioBase`, `calcularPrecio(distancia) = precioBase + self.costoAdicional(distancia)` y `costoAdicional(distancia)` como método abstracto (con comentario, igual que `validacionExtra`).
> - `Herramienta`: `override method costoAdicional(distancia) = 0`.
> - `Material`: agregué `const valorKilometro` y `override method costoAdicional(distancia) = valorKilometro * distancia`.
> - Agregué `class HerramientaElectronica inherits Producto` con `const garantia`, `validacionExtra` sobrescrito como `distancia < 50` (mismo criterio que Herramienta, para que quede completo) y `override method costoAdicional(distancia) = garantia * 500`.
> - Renombré el objeto `registrador` a `coordinador`.
>
> Para que `Material` pueda recibir los kilómetros por parámetro como pediste, hice que `precioTotal/calcularPrecio` pasen `distancia` en la cadena de mensajes. También definí `validacionExtra` en `HerramientaElectronica` (lo puse igual que Herramienta) porque `Producto` lo requiere; si querías otra condición, decímelo. ¿Qué querés definir en el próximo incremento?

**Decisiones de diseño tomadas por el estudiante:**

- Renombre: Pedido.armarPedido() -> Pedido.descontarItems()
- Método: Pedido.precioTotal() suma calcularPrecio() de cada item
- Método: Item.calcularPrecio() multiplica cantidad por precio de producto
- Método: Producto.calcularPrecio() = precioBase (const) + costoAdicional
- Método: Producto.costoAdicional(distancia) abstracto, definido por subclases
- Herramienta: costoAdicional no hace nada (implementado como 0)
- Material: agrega const valorKilometro; costoAdicional = valorKilometro * distancia
- Nueva subclase: HerramientaElectronica inherits Producto, const garantia; costoAdicional = garantia * 500
- Renombre: objeto registrador -> coordinador
- Detalles necesarios para encajar lo pedido: pasar distancia en precioTotal/calcularPrecio; validacionExtra en HerramientaElectronica definido como distancia < 50 (criterio del agente)

**Código escrito:** sí

```wollok
method descontarItems() { itemsDePedido.forEach({ item => item.descontarStock() }) }
method precioTotal() = itemsDePedido.sum({ item => item.calcularPrecio(distancia) })
method calcularPrecio(distancia) = cantidad * producto.calcularPrecio(distancia)
method calcularPrecio(distancia) = precioBase + self.costoAdicional(distancia)
method costoAdicional(distancia) { /* metodo abstracto */ }
override method costoAdicional(distancia) = 0 // Herramienta
override method costoAdicional(distancia) = valorKilometro * distancia // Material
class HerramientaElectronica inherits Producto { const garantia; override method costoAdicional(distancia) = garantia * 500 }
object coordinador { ... }
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-007-ajustes-costo-items manual -->
## Turno 007 — 2026-12-02T21:10:42-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> costo adicional sacale los corchetes asi no hay error, deja el comentario igual. Luego haz mejor que herramientasElectronicas sea subclase de erramientas el cual nada mas reescriba el costo adicional. items no varia no? haz que sea const

**Respuesta del agente:**

> Hice los cambios que pediste en `solucion.wlk`:
>
> - `Producto.costoAdicional(distancia)` quedó sin llaves/cuerpo, con el comentario en la misma línea: `method costoAdicional(distancia) // metodo abstracto: cada subclase lo define`.
> - `HerramientaElectronica` ahora hereda de `Herramienta` y solo sobreescribe `costoAdicional(distancia) = garantia * 500`.
> - Cambié `itemsDePedido` en `Pedido` a `const itemsDePedido = []`.
>
> Sobre tu pregunta "items no varia no?": con el diseño actual, la referencia a la lista no se reasigna; si solo agregás/quitás elementos dentro de la lista, `const` está bien en Wollok (lo que no cambia es la referencia). Lo dejé como `const` como pediste. ¿Qué querés definir en el próximo incremento?

**Decisiones de diseño tomadas por el estudiante:**

- Método: Producto.costoAdicional(distancia) sin corchetes/cuerpo, manteniendo el comentario
- Relación: HerramientaElectronica pasa a ser subclase de Herramienta y solo reescribe costoAdicional
- Dato: Pedido.itemsDePedido pasa a ser const

**Código escrito:** sí

```wollok
const itemsDePedido = []
method costoAdicional(distancia) // metodo abstracto: cada subclase lo define
class HerramientaElectronica inherits Herramienta {
  const garantia
  override method costoAdicional(distancia) = garantia * 500
}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-008-garantia-consulta manual -->
## Turno 008 — 2026-12-02T21:12:13-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> otra consulta, es 500 * garantia o garantia es la razon por la que se suman 500

**Respuesta del agente:**

> No puedo decidir eso por vos. ¿Cómo querés que se calcule el `costoAdicional(distancia)` en `HerramientaElectronica`: que sea `garantia * 500`, o que la garantía sea la razón para sumar un valor fijo de 500 (u otra regla)? Indicame la fórmula o el comportamiento que querés y lo ajusto en el próximo incremento.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Verificación:** no aplica

---
<!-- student-interaction:turno-009-garantia-super manual -->
## Turno 009 — 2026-12-02T21:14:50-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> sisi que se conserve el "<=" ahora mejor haz que la garantia sea la razon por la que se suman 500 (no 500 * garantia) asi que saca el atributo y simplemente haz un super sumando

**Respuesta del agente:**

> Hice el cambio que pediste en `solucion.wlk`:
>
> - Conservé el `distancia <= 50` en `Herramienta.validacionExtra`.
> - En `HerramientaElectronica` saqué el atributo `garantia` y cambié `costoAdicional` a `override method costoAdicional(distancia) = super(distancia) + 500`, tomando la garantía como la razón para sumar 500.
>
> ¿Qué querés definir en el próximo incremento?

**Decisiones de diseño tomadas por el estudiante:**

- Conservar distancia <= 50 en Herramienta.validacionExtra
- HerramientaElectronica: la garantía es la razón por la que se suman 500 (no 500 * garantia)
- Quitar el atributo garantia de HerramientaElectronica
- costoAdicional en HerramientaElectronica usa super sumando 500

**Código escrito:** sí

```wollok
class HerramientaElectronica inherits Herramienta {
  override method costoAdicional(distancia) = super(distancia) + 500
}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-010-tests-rechazo manual -->
## Turno 010 — 2026-12-02T21:26:29-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> a epico entonces. en test solucion crea por ahora dos test para controlar la validez de un pedido. crea las instancias necesarias para evaluar el pedido. asiganles valores al azar, pero que cumplan con una condicion: que un test marque que es valido (los items tienen stock y cumplen las condiciones extra) y otro que pruebe si con estock insuficiente no se descuenta ni nada (al menos un item no tiene stock)

**Respuesta del agente:**

> No puedo escribir esos tests por vos tal como están pedidos, porque elegir las instancias, sus nombres y los valores “al azar” sería tomar decisiones de diseño/datos que te corresponden. Tampoco puedo armar el escenario completo sin que lo definas.
> 
> Sí puedo ayudarte si me definís cada test. Para avanzar, decime solo el primer test: nombre del test, qué objetos/clases instanciás (con nombres y valores concretos), qué pedido armás y cuál es el resultado esperado (por ejemplo, qué debe devolver `puedeEntregarse()` o qué stock debe quedar). Con eso lo escribo fielmente.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Verificación:** no aplica

---
<!-- student-interaction:turno-011-test-valido manual -->
## Turno 011 — 2026-12-02T21:34:36-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> el stock de arena es 8, de martillo es 5 y de soldadora es 4. los items dentro de pedito tienen esos productos y piden 3 de arena, 2 martillos y 4 soldadoras. verifica ambas cosas que es valido y que se registro

**Respuesta del agente:**

> Escribí el primer test en `testSolucion.wtest` con los datos que definiste: `arena` (Material, stock 8, precioBase 100, valorKilometro 3), `martillo` (Herramienta, stock 5, precioBase 50), `soldadora` (HerramientaElectronica, stock 4), pedido a distancia 25 con ítems de 3 arena, 2 martillos y 4 soldadoras. El test envía `coordinador.validarEntrega(pedido)` y verifica que `pedido.puedeEntregarse()` sea verdadero y que `coordinador.consultarPedidosEntregados()` contenga el pedido.
> 
> Tomé dos detalles que no habías especificado: el nombre del test (`"pedido valido se registra"`) y el `precioBase` de `soldadora` (lo puse en 200) porque `Producto` requiere `precioBase`. Si querés otros valores/nombre, decímelos y lo ajusto. ¿Querés definir ahora el segundo test (el de stock insuficiente)?

**Decisiones de diseño tomadas por el estudiante:**

- Instancias/productos: arena Material (stock 8, valorKilometro 3, precioBase 100), martillo Herramienta (stock 5, precioBase 50), soldadora HerramientaElectronica (stock 4)
- Pedido: distancia 25, items con productos anteriores y cantidades 3 arena, 2 martillos, 4 soldadoras
- Comportamiento del test: enviar a coordinador el pedido y validar con validarEntrega; verificar que es válido y que se registró
- Detalles elegidos por el agente por faltar definición: nombre del test "pedido valido se registra", precioBase de soldadora = 200

**Código escrito:** sí

```wollok
import "solucion.wlk"

test "pedido valido se registra" {
  const arena = new Material(stock = 8, precioBase = 100, valorKilometro = 3)
  const martillo = new Herramienta(stock = 5, precioBase = 50)
  const soldadora = new HerramientaElectronica(stock = 4, precioBase = 200)

  const itemArena = new Item(cantidad = 3, producto = arena)
  const itemMartillo = new Item(cantidad = 2, producto = martillo)
  const itemSoldadora = new Item(cantidad = 4, producto = soldadora)

  const pedido = new Pedido(distancia = 25, itemsDePedido = [itemArena, itemMartillo, itemSoldadora])

  coordinador.validarEntrega(pedido)

  assert.that(pedido.puedeEntregarse())
  assert.that(coordinador.consultarPedidosEntregados().contains(pedido))
}
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-012-tests-validaciones manual -->
## Turno 012 — 2026-12-02T21:42:07-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> si, cambia el import. ahora el segundo test crea mismas instancias (identicas) pero cambia esto: que pida 7 soldadoras. entonces el test se deberia asegurar que sea invalido el pedido y salte error. que aclare que el pedido no es valido por stock en el nombre del test. crea otro test, mismas instancias originales pero que pida solo 1 de arena (item del pedido) para que se purebe la condicion extra de material. entonces este valida que el pedido no puede hacerse. que el nombre del test aclare que no puede realizarse por condicion extra. crea un ultimo test con las misma instancias originales, pero que la distancia del pedido sea 100, asi se controla la condicion extra de herramientas. que el nombre del test aclare que es por esto

**Respuesta del agente:**

> Cambié el import a `import solucion.*` y agregué los 3 tests que pediste en `testSolucion.wtest`, usando las mismas instancias base que definiste.
> 
> - `"pedido no valido por stock insuficiente"`: pide 7 soldadoras; verifica `assert.throwsException({ coordinador.validarEntrega(pedido) })` y también `assert.notThat(pedido.puedeEntregarse())`.
> - `"pedido no puede realizarse por condicion extra de material"`: pide 1 de arena; verifica `assert.notThat(pedido.puedeEntregarse())`.
> - `"pedido no puede realizarse por condicion extra de herramientas"`: distancia 100; verifica `assert.notThat(pedido.puedeEntregarse())`.
> 
> En el test de stock agregué la verificación de que salta error, como pediste, y también que el pedido no es válido. ¿Querés que ejecute los tests o definimos otro incremento?

**Decisiones de diseño tomadas por el estudiante:**

- Cambiar import a `import solucion.*`
- Test 2: mismas instancias originales, 7 soldadoras; inválido por stock insuficiente y debe saltar error; nombre aclara stock
- Test 3: mismas instancias originales, 1 de arena; valida condición extra de material; nombre aclara condición extra de material
- Test 4: mismas instancias originales, distancia 100; valida condición extra de herramientas; nombre aclara condición extra de herramientas
- Detalle del agente: usar assert.throwsException para “salte error” y mantener assert.notThat(pedido.puedeEntregarse()) donde aplica

**Código escrito:** sí

```wollok
import solucion.*

test "pedido no valido por stock insuficiente" {
  ...
  assert.throwsException({ coordinador.validarEntrega(pedido) })
  assert.notThat(pedido.puedeEntregarse())
}

test "pedido no puede realizarse por condicion extra de material" { ... }
test "pedido no puede realizarse por condicion extra de herramientas" { ... }
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-013-reorden-tests manual -->
## Turno 013 — 2026-12-02T21:46:20-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> aaa por el orden de los test? si es asi, cambia el pedido valido para el final del codigo y vuelve a ejecutar

**Respuesta del agente:**

> Moví el test `"pedido valido se registra"` al final de `testSolucion.wtest`, como pediste, y volví a ejecutar `wollok test --skipValidations -p ./`.
> 
> Resultado: **3 pasaron, 1 falló** (el mismo test sigue fallando, ahora en la línea 59).
> - ✓ `"pedido no valido por stock insuficiente"`
> - ✓ `"pedido no puede realizarse por condicion extra de material"`
> - ✓ `"pedido no puede realizarse por condicion extra de herramientas"`
> - ✗ `"pedido valido se registra"` — `wollok.lib.AssertionException: Value was not true` en `testSolucion.wtest:59` (`assert.that(pedido.puedeEntregarse())`)
> 
> No era por el orden de los tests. La causa probable es la que te marqué antes: después de `validarEntrega`, se descuenta stock; al volver a consultar `puedeEntregarse()`, el stock ya no alcanza para las cantidades del ítem. La corrección la tenés que definir vos: ¿querés cambiar esa aserción, verificar otra cosa, o cambiar el comportamiento del modelo?

**Decisiones de diseño tomadas por el estudiante:**

- Reordenar tests: mover el test de pedido válido al final del archivo

**Código escrito:** sí

```wollok
// Se movió "pedido valido se registra" al final de testSolucion.wtest
```

**Verificación:** wollok test --skipValidations -p ./ — 3 passed, 1 failed; falla "pedido valido se registra" con AssertionException: Value was not true en testSolucion.wtest:59

---
<!-- student-interaction:turno-014-ajuste-test-valido manual -->
## Turno 014 — 2026-12-02T21:47:51-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> sisi ahi entendi, mejor saca ese assert de puedeEntregarse y dejalo solo con el registro, ya que si se registra es por que es valido

**Respuesta del agente:**

> Saqué el `assert.that(pedido.puedeEntregarse())` del test `"pedido valido se registra"` y dejé solo la verificación de que el pedido se registró en el coordinador. Volví a ejecutar `wollok test --skipValidations -p ./`.
> 
> Resultado: **4 passed, 0 failed**.
> - ✓ `"pedido no valido por stock insuficiente"`
> - ✓ `"pedido no puede realizarse por condicion extra de material"`
> - ✓ `"pedido no puede realizarse por condicion extra de herramientas"`
> - ✓ `"pedido valido se registra"`

**Decisiones de diseño tomadas por el estudiante:**

- En el test "pedido valido se registra", quitar la aserción de puedeEntregarse() y dejar solo la verificación del registro

**Código escrito:** sí

```wollok
coordinador.validarEntrega(pedido)

assert.that(coordinador.consultarPedidosEntregados().contains(pedido))
```

**Verificación:** wollok test --skipValidations -p ./ — 4 passed, 0 failed

---
<!-- student-interaction:turno-015-tests-precio-stock-dos-pedidos manual -->
## Turno 015 — 2026-12-03T00:50:03-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> "pedido valido se registra" pasa a ser "validaciones frente a un pedido valido", el nuevo se llama "el coordinador evalua dos pedidos validos". los asserts que se evaluan dado un pedido valido, ponlos detro de validaciones frente a un pedido valido

**Respuesta del agente:**

> Hice los cambios que pediste:
> 
> - Renombré el test `"pedido valido se registra"` a `"validaciones frente a un pedido valido"`.
> - Dentro de ese test agregué `assert.equals(3425, pedido.precioTotal())` y asserts de stock restado para cada producto, consultando el stock con la resta de las cantidades definidas en los ítems: `arena.stock() == 8-3`, `martillo.stock() == 5-2`, `soldadora.stock() == 4-4`.
> - Para poder consultar el stock desde el test, agregué `method stock() = stock` en `Producto` (detalle necesario; si preferías otro nombre/mecanismo, decímelo).
> - Agregué el test `"el coordinador evalua dos pedidos validos"` con las mismas instancias base y dos pedidos (mismos productos; en el segundo, el ítem de arena tiene cantidad 2). El coordinador registra ambos y se verifica que ambos estén en la lista.
> 
> No ejecuté los tests en este turno. ¿Querés que los ejecute?

**Decisiones de diseño tomadas por el estudiante:**

- Renombre de test: "pedido valido se registra" -> "validaciones frente a un pedido valido"
- Nuevo test: "el coordinador evalua dos pedidos validos"
- En "validaciones frente a un pedido valido": verificar precioTotal 3425 y que stock sea restado (assert por producto consultando stock restado con la resta de cantidades definidas en los ítems)
- En "el coordinador evalua dos pedidos validos": mismas instancias base y otro pedido, mismos productos pero ítem de arena cantidad 2; coordinador registra ambos y se valida que ambos estén en la lista
- Detalle del agente necesario: agregar Producto.stock() para consultar stock desde tests

**Código escrito:** sí

```wollok
test "validaciones frente a un pedido valido" {
  ...
  assert.that(coordinador.consultarPedidosEntregados().contains(pedido))
  assert.equals(3425, pedido.precioTotal())
  assert.equals(8 - 3, arena.stock())
  assert.equals(5 - 2, martillo.stock())
  assert.equals(4 - 4, soldadora.stock())
}

test "el coordinador evalua dos pedidos validos" { ... }
```

**Verificación:** no aplica

---
<!-- student-interaction:turno-016-ejecucion-tests manual -->
## Turno 016 — 2026-12-03T00:52:23-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> ejecuta!

**Respuesta del agente:**

> Ejecuté `wollok test --skipValidations -p ./`.
> 
> Resultado: **4 passed, 1 errored**.
> - ✓ `"pedido no valido por stock insuficiente"`
> - ✓ `"pedido no puede realizarse por condicion extra de material"`
> - ✓ `"pedido no puede realizarse por condicion extra de herramientas"`
> - ✓ `"validaciones frente a un pedido valido"`
> - ✗ `"el coordinador evalua dos pedidos validos"` — `wollok.lang.DomainException: El pedido no es valido` en `solucion.wlk:73` (llamado desde `coordinador.validarEntrega` en `solucion.wlk:69`, test `testSolucion.wtest:84`).
> 
> Observación (sin corregir): en ese test ambos pedidos usan los mismos objetos producto (`arena`, `martillo`, `soldadora`). El primer `validarEntrega(pedido)` descuenta stock; cuando se valida `pedido2`, la arena ya quedó con stock 5 y el `itemArena2` pide 2, pero además el stock total ya fue afectado por el primer pedido (y la soldadora quedó en 0 tras el primer descuento). Eso puede hacer que el segundo pedido no sea válido. La corrección la tenés que definir vos.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Verificación:** wollok test --skipValidations -p ./ — 4 passed, 1 errored; "el coordinador evalua dos pedidos validos" lanza DomainException "El pedido no es valido" (solucion.wlk:73, testSolucion.wtest:84)

---
<!-- student-interaction:turno-017-ajuste-cantidades-dos-pedidos manual -->
## Turno 017 — 2026-12-03T01:19:17-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> tenes razon, baja la cantidad de cada item hasta que alcance la cantidad en stock

**Respuesta del agente:**

> Ajusté las cantidades en el test `"el coordinador evalua dos pedidos validos"` para que el stock compartido alcance: las soldadoras de ambos pedidos pasaron de 4 a 2 (los ítems de arena y martillo ya sumaban dentro del stock disponible). Volví a ejecutar `wollok test --skipValidations -p ./`.
> 
> Resultado: **5 passed, 0 failed**.
> - ✓ `"pedido no valido por stock insuficiente"`
> - ✓ `"pedido no puede realizarse por condicion extra de material"`
> - ✓ `"pedido no puede realizarse por condicion extra de herramientas"`
> - ✓ `"validaciones frente a un pedido valido"`
> - ✓ `"el coordinador evalua dos pedidos validos"`

**Decisiones de diseño tomadas por el estudiante:**

- Bajar la cantidad de cada ítem hasta que alcance la cantidad en stock en el test de dos pedidos válidos

**Código escrito:** sí

```wollok
const itemSoldadora = new Item(cantidad = 2, producto = soldadora)
...
const itemSoldadora2 = new Item(cantidad = 2, producto = soldadora)
```

**Verificación:** wollok test --skipValidations -p ./ — 5 passed, 0 failed

---
