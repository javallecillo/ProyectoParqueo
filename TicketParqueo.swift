class TicketParqueo {
    var numeroTicket: Int
    var vehiculo: Vehiculo
    var espacio: Espacio
    var horaEntrada: Int
    var horaSalida: Int?
    var totalPagar: Double
    var activo: Bool

    init(numeroTicket: Int, vehiculo: Vehiculo, espacio: Espacio, horaEntrada: Int){
        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
        self.horaSalida = nil
        self.totalPagar = 0.0
        self.activo = true
    }

    func registrarSalida(horaSalida: Int, tarifaHora: Double){
        self.activo = false
        self.horaSalida = horaSalida
        self.totalPagar = self.calcularPago(tarifaHora: tarifaHora)
    }

    func calcularPago(tarifaHora: Double) -> Double {
        var horas = self.horaSalida! - self.horaEntrada

        if horas == 0 {
            horas = 1
        }

        return Double(horas) * tarifaHora
    }

    func mostrarTicket(){
        if self.activo {
            print("=== TICKET DE ENTRADA ===")
            print("== Vehículo ingresado correctamente ==")
            print("Número de Ticket: \(self.numeroTicket)")
            print("Placa: \(self.vehiculo.placa)")
            print("Marca: \(self.vehiculo.marca)")
            print("Espacio Asignado: \(self.espacio.numero)")
            print("Hora de Entrada: \(self.horaEntrada):00\n")
        } else {
            var horasCobradas = self.horaSalida! - self.horaEntrada
            if horasCobradas == 0 {
                horasCobradas = 1
            }

            print("=== SALIDA REGISTRADA ===")
            print("Placa: \(self.vehiculo.placa)")
            print("Espacio: \(self.espacio.numero)")
            print("Hora de Entrada: \(self.horaEntrada):00")
            print("Hora de Salida: \(self.horaSalida ?? 0):00")
            print("Horas: \(horasCobradas)")
            print("Total a pagar: L. \(self.totalPagar)\n")
        }
    }

}