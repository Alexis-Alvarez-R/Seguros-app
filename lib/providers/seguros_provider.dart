import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/cliente_dto.dart';
import '../models/cobertura_dto.dart';
import '../models/poliza_dto.dart';
import '../models/create_poliza_dto.dart';

class SegurosProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<PolizaDto> polizas = [];
  List<ClienteDto> clientes = [];
  List<CoberturaDto> coberturas = [];

  bool isLoading = false;
  String? errorMessage;


  Future<void> cargarDatosIniciales() async {
    _setLoading(true);
    try {
      errorMessage = null;
      polizas = await _apiService.getPolizas();
      clientes = await _apiService.getClientes();
      coberturas = await _apiService.getCoberturas();
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception:', '');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> cargarPolizas() async {
    try {
      polizas = await _apiService.getPolizas();
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
    }
  }

  Future<bool> emitirNuevaPoliza(CreatePolizaDto nuevaPoliza) async {
    _setLoading(true);
    try {
      await _apiService.emitirPoliza(nuevaPoliza);
      await cargarPolizas();
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception:', '');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> eliminarPoliza(int idPoliza) async {
    try {
      bool eliminado = await _apiService.eliminarPoliza(idPoliza);
      if (eliminado) {
        polizas.removeWhere((p) => p.idPoliza == idPoliza);
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<PolizaDto> obtenerPolizaPorId(int idPoliza) async {
    try {
      errorMessage = null;
      final poliza = await _apiService.getPolizaById(idPoliza);
      return poliza;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception:', '');
      notifyListeners();
      rethrow;
    }
  }
}