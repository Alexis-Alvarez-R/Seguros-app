import 'package:flutter/material.dart';
import '../providers/seguros_provider.dart';
import '../models/poliza_dto.dart';

class DetallePolizaScreen extends StatefulWidget {
  final int idPoliza;
  final SegurosProvider provider;

  const DetallePolizaScreen({
    super.key,
    required this.idPoliza,
    required this.provider,
  });

  @override
  State<DetallePolizaScreen> createState() => _DetallePolizaScreenState();
}

class _DetallePolizaScreenState extends State<DetallePolizaScreen> {
  PolizaDto? _polizaDetalle;
  bool _cargando = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarDetalle();
  }

  Future<void> _cargarDetalle() async {
    try {
      final resultado = await widget.provider.obtenerPolizaPorId(widget.idPoliza);
      setState(() {
        _polizaDetalle = resultado;
        _cargando = false;
      });
    } catch (e) {
      setState(() {

        _error = widget.provider.errorMessage ?? 'No se pudo cargar el detalle de la póliza.';
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Póliza #${widget.idPoliza}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _error!,
            style: const TextStyle(color: Colors.red, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      )
          : _polizaDetalle == null
          ? const Center(child: Text('No se encontraron datos de la poliza.'))
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.verified_user, size: 50, color: Colors.green),
                  const SizedBox(height: 10),
                  Text(
                    'Cliente: ${_polizaDetalle!.nombreCliente ?? "N/A"}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const Divider(height: 24),
                  _buildFilaDetalle('Suma Asegurada', '\$${_polizaDetalle!.sumaAsegurada.toStringAsFixed(2)}'),
                  _buildFilaDetalle('Prima Total', '\$${_polizaDetalle!.primaTotal.toStringAsFixed(2)}', destacar: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),


          const Text('Información del Vehículo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          _buildFilaDetalle('Placa', _polizaDetalle!.placaVehiculo ?? 'N/A'),
          _buildFilaDetalle('Marca / Modelo', '${_polizaDetalle!.marcaVehiculo ?? "N/A"} / ${_polizaDetalle!.modeloVehiculo ?? "N/A"}'),
          const SizedBox(height: 20),

          const SizedBox(height: 20),
          const Text('Detalles del Contrato', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          _buildFilaDetalle('Nº Póliza', _polizaDetalle!.numeroPoliza),
          _buildFilaDetalle('Identificación', _polizaDetalle!.identificacionCliente),
          _buildFilaDetalle('Email', _polizaDetalle!.emailCliente),
          _buildFilaDetalle('Fecha Emisión', _polizaDetalle!.fechaEmision.toString().split(' ')[0]),
          const SizedBox(height: 20),


          const Text('Coberturas Incluidas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          if (_polizaDetalle!.coberturasNombres == null || _polizaDetalle!.coberturasNombres!.isEmpty)
            const Text('Esta póliza no cuenta con coberturas registradas.', style: TextStyle(color: Colors.grey))
          else
            ..._polizaDetalle!.coberturasNombres!.map<Widget>((cob) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.check_circle, color: Colors.blue),
                title: Text(cob),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildFilaDetalle(String titulo, String valor, {bool destacar = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo, style: TextStyle(color: Colors.grey.shade700, fontSize: 15)),
          Text(
            valor,
            style: TextStyle(
              fontSize: 15,
              fontWeight: destacar ? FontWeight.bold : FontWeight.w500,
              color: destacar ? Colors.blue.shade700 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}