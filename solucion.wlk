class Pedido {
  const distancia
  var itemsDePedido = []

  method puedeEntregarse() = itemsDePedido.all({ item => item.esValido()})

}
class Item {
  const cantidad
  const producto

  method esValido() = producto.hayStock(cantidad) && producto.validacionExtra()
}

class Producto {
  var stock

  method hayStock(cantidad) = stock >= cantidad
}

class Material inherits Producto {

}

class Herramienta inherits Producto {

}
