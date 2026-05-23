class Vehiculo {
    var placa: String
    var marca: String
    var color: String
    var tipo: String

    init(placa: String, marca: String, color: String, tipo: String){
        self.placa = placa
        self.marca = marca
        self.color = color
        self.tipo = tipo
    }

    func mostrarVehiculo() {
        print("=== DATOS DEL VEHICULO ===")
        print("Placa: \(self.placa)")
        print("Marca: \(self.marca)")
        print("Color: \(self.color)")
        print("Tipo: \(self.tipo)")
    }
}