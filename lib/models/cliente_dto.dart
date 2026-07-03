class ClienteDto {
  final int idCliente;
  final String nombre;
  final String identificacion;
  final String email;

  ClienteDto({
    required this.idCliente,
    required this.nombre,
    required this.identificacion,
    required this.email,
  });

  factory ClienteDto.fromJson(Map<String, dynamic> json) {
    return ClienteDto(
      idCliente: json['idCliente'] ?? 0,
      nombre: json['nombre'] ?? '',
      identificacion: json['identificacion'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'idCliente': idCliente,
    'nombre': nombre,
    'identificacion': identificacion,
    'email': email,
  };
}