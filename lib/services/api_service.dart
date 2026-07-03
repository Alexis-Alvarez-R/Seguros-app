import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cliente_dto.dart';
import '../models/cobertura_dto.dart';
import '../models/poliza_dto.dart';
import '../models/create_poliza_dto.dart';

class ApiService {
  final String baseUrl = "https://10.0.2.2:7271/api";

  Map<String, String> get _headers => {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
  };

  Future<List<ClienteDto>> getClientes() async {
    final response = await http.get(Uri.parse('$baseUrl/Cliente'), headers: _headers);
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => ClienteDto.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar clientes: ${response.body}');
    }
  }

  Future<ClienteDto> getClienteById(int idCliente) async {
    final response = await http.get(Uri.parse('$baseUrl/Cliente/$idCliente'), headers: _headers);
    if (response.statusCode == 200) {
      return ClienteDto.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Cliente no encontrado');
    }
  }

  Future<List<CoberturaDto>> getCoberturas() async {
    final response = await http.get(Uri.parse('$baseUrl/Cobertura'), headers: _headers);
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => CoberturaDto.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar coberturas');
    }
  }

  Future<List<PolizaDto>> getPolizas() async {
    final response = await http.get(Uri.parse('$baseUrl/Poliza'), headers: _headers);
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => PolizaDto.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar historial de polizas');
    }
  }

  Future<PolizaDto> getPolizaById(int idPoliza) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/Poliza/$idPoliza'), headers: _headers);
      if (response.statusCode == 200) {
        return PolizaDto.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Poliza no encontrada');
      }
    } catch (e) {
      throw Exception('Error de conexion: $e');
    }
  }

  Future<PolizaDto> emitirPoliza(CreatePolizaDto poliza) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Poliza/emitir'),
      headers: _headers,
      body: jsonEncode(poliza.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return PolizaDto.fromJson(jsonDecode(response.body));
    } else {
      final errorData = jsonDecode(response.body);
      throw Exception(errorData['BusinessError'] ?? 'Error al emitir la poliza');
    }
  }

  Future<bool> eliminarPoliza(int idPoliza) async {
    final response = await http.delete(Uri.parse('$baseUrl/Poliza/$idPoliza'), headers: _headers);
    return response.statusCode == 204;
  }
}