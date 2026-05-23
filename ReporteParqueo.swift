class ReporteParqueo {
    var parqueo: Parqueo

    init(parqueo: Parqueo){
        self.parqueo = parqueo
    }

    func mostrarEspaciosDisponibles() {
        var contador = 0

        for espacio in self.parqueo.espacios {
            if !espacio.ocupado {
                contador += 1
            }
        }

        print("Espacios Disponibles: \(contador)")
    }

    func mostrarEspaciosOcupados() {
        var contador = 0

        for espacio in self.parqueo.espacios {
            if espacio.ocupado {
                contador += 1
            }
        }

        print("Espacios Ocupados: \(contador)")
    }

    func mostrarTotalRecaudado() {
        var total = 0.0

        for ticket in self.parqueo.tickets {
            total += ticket.totalPagar
        }

        print("=== TOTAL RECAUDADO ===")
        print("L. \(total)")
        print("\n")
    }
}