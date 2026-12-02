class Pedido {
  const distancia
  var itemsDePedido = []

  method puedeEntregarse() = itemsDePedido.all({ item => item.esValido(distancia) })

}
class Item {
  const cantidad
  const producto

  method esValido(distancia) = producto.hayStock(cantidad) && producto.validacionExtra(distancia, cantidad)
}

class Producto {
  var stock

  method hayStock(cantidad) = stock >= cantidad

  method validacionExtra(distancia, cantidad) {
    // metodo abstracto: cada subclase lo define
  }
}

class Material inherits Producto {
  override method validacionExtra(distancia, cantidad) = cantidad >= 2
}

class Herramienta inherits Producto {
  override method validacionExtra(distancia, cantidad) = distancia < 50
}
