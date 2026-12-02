class Pedido {
  const distancia
  var itemsDePedido = []

  method puedeEntregarse() = itemsDePedido.all({ item => item.esValido(distancia) })

  method armarPedido() {
    itemsDePedido.forEach({ item => item.descontarStock() })
  }
}
class Item {
  const cantidad
  const producto

  method esValido(distancia) = producto.hayStock(cantidad) && producto.validacionExtra(distancia, cantidad)

  method descontarStock() {
    producto.descontarStock(cantidad)
  }
}

class Producto {
  var stock

  method hayStock(cantidad) = stock >= cantidad

  method validacionExtra(distancia, cantidad) {
    // metodo abstracto: cada subclase lo define
  }

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }
}

class Material inherits Producto {
  override method validacionExtra(distancia, cantidad) = cantidad >= 2
}

class Herramienta inherits Producto {
  override method validacionExtra(distancia, cantidad) = distancia < 50
}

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
