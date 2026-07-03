import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/seguros_provider.dart';
import '../models/create_poliza_dto.dart';
import '../models/cliente_dto.dart';

class EmitirPolizaScreen extends StatefulWidget {
  const EmitirPolizaScreen({super.key});

  @override
  State<EmitirPolizaScreen> createState() => _EmitirPolizaScreenState();
}

class _EmitirPolizaScreenState extends State<EmitirPolizaScreen> {
  final _formKey = GlobalKey<FormState>();

  int? _idClienteSeleccionado;
  final List<int> _coberturasSeleccionadasIds = [];

  final _placaCtrl = TextEditingController();
  final _marcaCtrl = TextEditingController();
  final _modeloCtrl = TextEditingController();
  final _anioCtrl = TextEditingController();
  final _valorComercialCtrl = TextEditingController();
  final _sumaAseguradaCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<SegurosProvider>();
      if (p.clientes.isEmpty || p.coberturas.isEmpty) {
        p.cargarDatosIniciales();
      }
    });
  }

  @override
  void dispose() {
    _placaCtrl.dispose();
    _marcaCtrl.dispose();
    _modeloCtrl.dispose();
    _anioCtrl.dispose();
    _valorComercialCtrl.dispose();
    _sumaAseguradaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SegurosProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Emision')),
      resizeToAvoidBottomInset: true,
      body: p.isLoading && p.clientes.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<int>(
              hint: const Text('Selecciona el Cliente'),
              decoration: const InputDecoration(
                labelText: 'Cliente *',
                border: OutlineInputBorder(),
              ),
              value: _idClienteSeleccionado,
              items: p.clientes.isEmpty
                  ? null
                  : p.clientes
                  .map((ClienteDto c) => DropdownMenuItem<int>(
                value: c.idCliente,
                child: Text(c.nombre),
              ))
                  .toList(),
              onChanged: p.clientes.isEmpty
                  ? null
                  : (val) => setState(() => _idClienteSeleccionado = val),
              validator: (val) => val == null ? 'El cliente es obligatorio' : null,
            ),
            const SizedBox(height: 20),

            const Text('Datos del Vehículo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            TextFormField(controller: _placaCtrl, decoration: const InputDecoration(labelText: 'Placa'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: _marcaCtrl, decoration: const InputDecoration(labelText: 'Marca'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: _modeloCtrl, decoration: const InputDecoration(labelText: 'Modelo'), validator: (v) => v!.isEmpty ? 'Requerido' : null),

            TextFormField(
              controller: _anioCtrl,
              decoration: const InputDecoration(labelText: 'Año Fabricación'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                if (int.tryParse(v) == null) return 'Ingrese un año válido';
                return null;
              },
            ),
            TextFormField(
              controller: _valorComercialCtrl,
              decoration: const InputDecoration(labelText: 'Valor Comercial'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                final n = num.tryParse(v);
                if (n == null) return 'Ingrese un número válido';
                if (n <= 0) return 'El valor comercial debe ser mayor a 0';
                return null;
              },
            ),

            const Text('Configuración de Póliza', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            TextFormField(
              controller: _sumaAseguradaCtrl,
              decoration: const InputDecoration(labelText: 'Suma Asegurada'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                final n = num.tryParse(v);
                if (n == null) return 'Ingrese un número válido';
                if (n <= 0) return 'La suma asegurada debe ser mayor a 0';
                return null;
              },
            ),

            const Text('Seleccione Coberturas *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            ...p.coberturas.map((cob) {
              return CheckboxListTile(
                title: Text(cob.nombreCobertura),
                subtitle: Text('Coste: \$${cob.montoCobertura.toStringAsFixed(2)}'),
                value: _coberturasSeleccionadasIds.contains(cob.idCobertura),
                onChanged: (bool? checked) {
                  setState(() {
                    if (checked == true) {
                      _coberturasSeleccionadasIds.add(cob.idCobertura);
                    } else {
                      _coberturasSeleccionadasIds.remove(cob.idCobertura);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 150),
          ],
        ),
      ),

      bottomNavigationBar: p.clientes.isEmpty
          ? null
          : Container(
        padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 12 : 24,
            top: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
        ),
        child: SafeArea(
          child: p.isLoading
              ? const SizedBox(height: 50, child: Center(child: CircularProgressIndicator()))
              : ElevatedButton(
            onPressed: _enviarFormulario,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 2,
            ),
            child: const Text('Emitir Poliza de Seguro',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  void _enviarFormulario() async {
    if (!_formKey.currentState!.validate()) return;
    if (_coberturasSeleccionadasIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Debe seleccionar al menos una cobertura.')));
      return;
    }

    final nuevaPoliza = CreatePolizaDto(
      idCliente: _idClienteSeleccionado!,
      sumaAsegurada: double.parse(_sumaAseguradaCtrl.text),
      coberturasIds: _coberturasSeleccionadasIds,
      vehiculo: CreateVehiculoDto(
        placa: _placaCtrl.text,
        marca: _marcaCtrl.text,
        modelo: _modeloCtrl.text,
        anioFabricacion: int.parse(_anioCtrl.text),
        valorComercial: double.parse(_valorComercialCtrl.text),
      ),
    );

    final provider = context.read<SegurosProvider>();
    bool exito = await provider.emitirNuevaPoliza(nuevaPoliza);

    if (exito && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡Póliza Emitida Exitosamente!')));
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: ${provider.errorMessage}'),
          backgroundColor: Colors.red));
    }
  }
}