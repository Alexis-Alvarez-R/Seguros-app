class CoberturaDto {
  final int idCobertura;
  final String nombreCobertura;
  final double montoCobertura;

  CoberturaDto({
    required this.idCobertura,
    required this.nombreCobertura,
    required this.montoCobertura,
  });

  factory CoberturaDto.fromJson(Map<String, dynamic> json) {
    return CoberturaDto(
      idCobertura: json['idCobertura'] ?? 0,
      nombreCobertura: json['nombreCobertura'] ?? '',
      montoCobertura: (json['montoCobertura'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'idCobertura': idCobertura,
    'nombreCobertura': nombreCobertura,
    'montoCobertura': montoCobertura,
  };
}