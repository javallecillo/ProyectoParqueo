// Crear parqueo 
// Crear espacios
// Crear vehículos
// Ingresar vehículos
// Intentar ingresar un vehículo repetido
// Retirar un vehículo
// Mostrar vehículos dentro
// Mostrar espacios disponibles
// Mostrar total recaudado


let parqueoElCentro = Parqueo(nombre: "Parqueo El Centro", tarifaHora: 20.00)

for i in 1...5 {
    let nuevoEspacio = Espacio(numero: i)
    parqueoElCentro.agregarEspacio(espacio: nuevoEspacio)
}

let reporte = ReporteParqueo(parqueo: parqueoElCentro)

let carro1 = Vehiculo(placa: "HAA1234", marca: "Toyota", color: "Blanco", tipo: "Carro")

let carro2 = Vehiculo(placa: "HBB1234", marca: "Ford", color: "Gris", tipo: "Carro")

let carro3 = Vehiculo(placa: "HCC1234", marca: "Chevrolet", color: "Rojo", tipo: "Carro")

parqueoElCentro.ingresarVehiculo(vehiculo: carro1, horaEntrada: 8)
parqueoElCentro.ingresarVehiculo(vehiculo: carro2, horaEntrada: 9)
parqueoElCentro.ingresarVehiculo(vehiculo: carro3, horaEntrada: 9)

parqueoElCentro.ingresarVehiculo(vehiculo: carro1, horaEntrada: 11)

parqueoElCentro.retirarVehiculo(placa: "HAA1234", horaSalida: 11)

parqueoElCentro.mostrarVehiculosDentro()

parqueoElCentro.mostrarEspacios()

reporte.mostrarTotalRecaudado()