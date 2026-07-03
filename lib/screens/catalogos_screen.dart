import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/seguros_provider.dart';

class CatalogosScreen extends StatefulWidget {
  const CatalogosScreen({super.key});

  @override
  State<CatalogosScreen> createState() => _CatalogosScreenState();
}

class _CatalogosScreenState extends State<CatalogosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SegurosProvider>().cargarDatosIniciales();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SegurosProvider>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Clientes y Coberturas'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.badge), text: 'Clientes'),
              Tab(icon: Icon(Icons.verified_user), text: 'Coberturas'),
            ],
          ),
        ),
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
          children: [
            provider.clientes.isEmpty
                ? const Center(child: Text('No hay clientes registrados.'))
                : ListView.builder(
              itemCount: provider.clientes.length,
              itemBuilder: (_, i) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(provider.clientes[i].nombre),
                subtitle: Text('ID: ${provider.clientes[i].identificacion} • ${provider.clientes[i].email}'),
              ),
            ),
            provider.coberturas.isEmpty
                ? const Center(child: Text('No hay coberturas registradas.'))
                : ListView.builder(
              itemCount: provider.coberturas.length,
              itemBuilder: (_, i) => ListTile(
                leading: const CircleAvatar(
                    backgroundColor: Colors.greenAccent,
                    child: Icon(Icons.attach_money, color: Colors.black)),
                title: Text(provider.coberturas[i].nombreCobertura),
                trailing: Text(
                    '\$${provider.coberturas[i].montoCobertura.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}