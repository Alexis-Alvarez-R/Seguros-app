class PolizaDto {
  final int idPoliza;
  final String numeroPoliza;
  final DateTime fechaEmision;
  final double sumaAsegurada;
  final double primaTotal;
  final int idCliente;
  final String nombreCliente;
  final String identificacionCliente;
  final String emailCliente;
  final int idVehiculo;
  final String placaVehiculo;
  final String marcaVehiculo;
  final String modeloVehiculo;
  final List<String> coberturasNombres;

  PolizaDto({
    required this.idPoliza,
    required this.numeroPoliza,
    required this.fechaEmision,
    required this.sumaAsegurada,
    required this.primaTotal,
    required this.idCliente,
    required this.nombreCliente,
    required this.identificacionCliente,
    required this.emailCliente,
    required this.idVehiculo,
    required this.placaVehiculo,
    required this.marcaVehiculo,
    required this.modeloVehiculo,
    required this.coberturasNombres,
  });

  factory PolizaDto.fromJson(Map<String, dynamic> json) {
    return PolizaDto(
      idPoliza: json['idPoliza'] ?? 0,
      numeroPoliza: json['numeroPoliza'] ?? '',
      fechaEmision: DateTime.parse(json['fechaEmision'] ?? DateTime.now().toString()),
      sumaAsegurada: (json['sumaAsegurada'] as num?)?.toDouble() ?? 0.0,
      primaTotal: (json['primaTotal'] as num?)?.toDouble() ?? 0.0,
      idCliente: json['idCliente'] ?? 0,
      nombreCliente: json['nombreCliente'] ?? '',
      identificacionCliente: json['identificacionCliente'] ?? '',
      emailCliente: json['emailCliente'] ?? '',
      idVehiculo: json['idVehiculo'] ?? 0,
      placaVehiculo: json['placaVehiculo'] ?? '',
      marcaVehiculo: json['marcaVehiculo'] ?? '',
      modeloVehiculo: json['modeloVehiculo'] ?? '',
      coberturasNombres: List<String>.from(json['coberturasNombres'] ?? []),
    );
  }
}