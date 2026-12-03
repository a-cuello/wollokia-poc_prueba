class Pedido {
  const distancia
  var itemsDePedido = []

  method puedeEntregarse() = itemsDePedido.all({ item => item.esValido(distancia) })

  method descontarItems() {
    itemsDePedido.forEach({ item => item.descontarStock() })
  }

  method precioTotal() = itemsDePedido.sum({ item => item.calcularPrecio(distancia) })
}
class Item {
  const cantidad
  const producto

  method esValido(distancia) = producto.hayStock(cantidad) && producto.validacionExtra(distancia, cantidad)

  method descontarStock() {
    producto.descontarStock(cantidad)
  }

  method calcularPrecio(distancia) = cantidad * producto.calcularPrecio(distancia)
}

class Producto {
  var stock
  const precioBase

  method hayStock(cantidad) = stock >= cantidad

  method validacionExtra(distancia, cantidad) {
    // metodo abstracto: cada subclase lo define
  }

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }

  method calcularPrecio(distancia) = precioBase + self.costoAdicional(distancia)

  method costoAdicional(distancia) {
    // metodo abstracto: cada subclase lo define
  }
}

class Material inherits Producto {
  const valorKilometro

  override method validacionExtra(distancia, cantidad) = cantidad >= 2

  override method costoAdicional(distancia) = valorKilometro * distancia
}

class Herramienta inherits Producto {
  override method validacionExtra(distancia, cantidad) = distancia < 50

  override method costoAdicional(distancia) = 0
}

class HerramientaElectronica inherits Producto {
  const garantia

  override method validacionExtra(distancia, cantidad) = distancia < 50

  override method costoAdicional(distancia) = garantia * 500
}

object coordinador {
  var pedidosEntregados = []

  method validarEntrega(pedido) {
    if (pedido.puedeEntregarse()) {
      self.registrarPedido(pedido)
      pedido.descontarItems()
    } else {
      self.error("El pedido no es valido")
    }
  }

  method registrarPedido(pedido) {
    pedidosEntregados.add(pedido)
  }

  method consultarPedidosEntregados() = pedidosEntregados
}
