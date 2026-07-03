import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/seguros_provider.dart';
import 'emitir_poliza_screen.dart';
import 'catalogos_screen.dart';
import 'detalle_poliza_screen.dart';

class HistorialPolizasScreen extends StatefulWidget {
  const HistorialPolizasScreen({super.key});

  @override
  State<HistorialPolizasScreen> createState() => _HistorialPolizasScreenState();
}

class _HistorialPolizasScreenState extends State<HistorialPolizasScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SegurosProvider>().cargarDatosIniciales();
    });
  }

  @override
  Widget build(BuildContext context) {
    final segurosProvider = context.watch<SegurosProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Seguros'),
        actions: [
          IconButton(
            icon: const Icon(Icons.people_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CatalogosScreen()),
            ),
          ),
        ],
      ),
      body: segurosProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : segurosProvider.polizas.isEmpty
          ? const Center(child: Text('No hay polizas emitidas en el sistema.'))
          : ListView.builder(
        itemCount: segurosProvider.polizas.length,
        itemBuilder: (context, index) {
          final poliza = segurosProvider.polizas[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(poliza.numeroPoliza, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cliente: ${poliza.nombreCliente}'),
                  Text('Vehículo: ${poliza.marcaVehiculo} ${poliza.modeloVehiculo} (${poliza.placaVehiculo})'),
                  Text(
                      'Prima Total: \$${poliza.primaTotal.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)
                  ),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _confirmarEliminacion(context, segurosProvider, poliza.idPoliza),
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetallePolizaScreen(
                      idPoliza: poliza.idPoliza,
                      provider: segurosProvider,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EmitirPolizaScreen()),
        ),
        label: const Text('Emitir Poliza'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _confirmarEliminacion(BuildContext context, SegurosProvider provider, int idPoliza) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Eliminar Poliza?'),
        content: const Text('Esta acción no se puede deshacer en el sistema.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              provider.eliminarPoliza(idPoliza);
              Navigator.pop(ctx);
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}