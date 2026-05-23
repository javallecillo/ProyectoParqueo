class Parqueo {
    var nombre: String
    var tarifaHora: Double
    var espacios: [Espacio]
    var tickets: [TicketParqueo]

    init(nombre:String, tarifaHora:Double){
        self.nombre = nombre
        self.tarifaHora = tarifaHora
        self.espacios = []
        self.tickets = []
    }

    func agregarEspacio(espacio: Espacio){
        self.espacios.append(espacio)
    }

    func mostrarEspacios(){
        print("=== ESPACIOS DISPONIBLES ===")
        for espacio in self.espacios{
            espacio.mostrarEspacio()
        }
        print("\n")
    }

    func buscarEspacioDisponible() -> Espacio?{
        for espacio in self.espacios{
            if !espacio.ocupado{
                return espacio
            }
        }

        return nil
    }

    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int){
        for ticket in self.tickets {

            if ticket.vehiculo.placa == vehiculo.placa && ticket.activo == true {
                print("!!! ERROR: !!! \nEl vehículo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.\n")
                
                return
            }
        }

        let espacioDisponible = self.buscarEspacioDisponible()

        if espacioDisponible == nil {
            print("No hay espacios disponibles.")

            return
        }

        espacioDisponible!.ocupar(vehiculo: vehiculo)

        let nuevoTicket = TicketParqueo (
            numeroTicket: self.tickets.count + 1, 
            vehiculo: vehiculo, 
            espacio: espacioDisponible!, 
            horaEntrada: horaEntrada
        )

        self.tickets.append(nuevoTicket)

        nuevoTicket.mostrarTicket()

    }

    func retirarVehiculo(placa: String, horaSalida: Int) {
        var encontrado = false

        for ticket in self.tickets {
            if ticket.vehiculo.placa == placa && ticket.activo == true {
                encontrado = true

                ticket.registrarSalida(horaSalida: horaSalida, tarifaHora: self.tarifaHora)
                ticket.espacio.liberar()
                ticket.mostrarTicket()

                return

            } 
        }

        if !encontrado {
            print("!!! ERROR: !!! \nEl vehículo con placa \(placa) no se encuentra dentro del parqueo.\n")
        }
    }

    func mostrarVehiculosDentro(){
        print("=== VEHICULOS DENTRO ===")
        for ticket in self.tickets {
            if ticket.activo {
                print("Placa: \(ticket.vehiculo.placa) - Marca: \(ticket.vehiculo.marca) - Espacio: \(ticket.espacio.numero)")
            }
        }
        print("\n")
    }

    func mostrarHistorialTickets() {
        print("=== HISTORIAL DE TICKETS ===")
        for ticket in self.tickets {
            ticket.mostrarTicket()
        }
    }

}