object bicicleta {
    method peso() = 5
}

object camion {
    var cantidadAcomplados = 1

    method cambiarCantidadAcomplados(nuevaCantidad) {
        cantidadAcomplados = nuevaCantidad
    }

    method peso() = cantidadAcomplados * 500
}