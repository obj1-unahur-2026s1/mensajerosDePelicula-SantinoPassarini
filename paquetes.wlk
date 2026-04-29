import destinos.*

object paquete {
    
    var property destino = brooklyn

    var estaPago = false

    method precio() = 50

    method puedeSerEntregado(unMensajero) {
        return destino.dejaPasar(unMensajero) and estaPago
    }

    method registrarPago() {estaPago = true}
    method rechazarPago() {estaPago = false}

    method estaPago() = estaPago
}

object paquetito {

    var property destino = brooklyn

    method precio() = 0

    method puedeSerEntregado(unMensajero) {
        return destino.dejaPasar(unMensajero)
    }

    method estaPago() {
        return true
    }
}

object paqueton {
    
    var importeAbonado = 0

    const destinos = #{}

    method precio() = destinos.size() * 100

    method registrarPago(unValor) {
        importeAbonado = (importeAbonado + unValor).min(self.precio())
    }

    method estaPago() {
        return importeAbonado >= self.precio()
    }
}