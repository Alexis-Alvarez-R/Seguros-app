class CreatePolizaDto {
  final int idCliente;
  final CreateVehiculoDto vehiculo;
  final List<int> coberturasIds;
  final double sumaAsegurada;

  CreatePolizaDto({
    required this.idCliente,
    required this.vehiculo,
    required this.coberturasIds,
    required this.sumaAsegurada,
  });

  Map<String, dynamic> toJson() => {
    'idCliente': idCliente,
    'vehiculo': vehiculo.toJson(),
    'coberturasIds': coberturasIds,
    'sumaAsegurada': sumaAsegurada,
  };
}

class CreateVehiculoDto {
  final String placa;
  final String marca;
  final String modelo;
  final int anioFabricacion;
  final double valorComercial;

  CreateVehiculoDto({
    required this.placa,
    required this.marca,
    required this.modelo,
    required this.anioFabricacion,
    required this.valorComercial,
  });

  Map<String, dynamic> toJson() => {
    'placa': placa,
    'marca': marca,
    'modelo': modelo,
    'anioFabricacion': anioFabricacion,
    'valorComercial': valorComercial,
  };
}