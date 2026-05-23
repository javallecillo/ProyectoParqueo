class Espacio {
    var numero: Int
    var ocupado: Bool
    var vehiculo: Vehiculo?

    init(numero: Int){
        self.numero = numero
        self.ocupado = false
        self.vehiculo = nil
    }

    func ocupar(vehiculo: Vehiculo){
        self.ocupado = true
        self.vehiculo = vehiculo
    }

    func liberar(){
        self.ocupado = false
        self.vehiculo = nil
    }

    func mostrarEspacio(){
        if !self.ocupado{
            print("Espacio \(self.numero) - Disponible")
        }
    }
}