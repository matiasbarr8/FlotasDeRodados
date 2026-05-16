import autos.*
class Pedido {
    const property distancia
    var property tiempoMaximo
    const property cantidadPasajeros
    const coloresIncompatibles = new List()
    method velocidadRequerida() {
        return distancia / tiempoMaximo
    }
    method unAutoPuedeSatisfacerUnPedido(unAuto) {
        return unAuto.velocidad() >= self.velocidadRequerida() + 10 && unAuto.pasajeros() >= self.cantidadPasajeros() &&
        self.elAutoCumpleElColor(unAuto)
    }
    method elAutoCumpleElColor(auto) = coloresIncompatibles.all({color => color != auto.color()})
    method acelerar(){
        tiempoMaximo = 0.max(tiempoMaximo - 1)
    }
    method relajar(){
        tiempoMaximo = tiempoMaximo + 1
    }
}