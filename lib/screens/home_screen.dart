import 'package:flutter/material.dart';
import 'package:proveedores/database/app_database.dart';
import 'package:proveedores/models/proveedor.dart';
import 'package:proveedores/services/sync_service.dart';
import 'add_proveedor_screen.dart';
import 'edit_proveedor_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppDatabase db;
  final SyncService syncService;
  const HomeScreen({super.key, required this.db, required this.syncService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _sincronizar() async {
    final msg = await widget.syncService.sincronizar();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _eliminar(ProveedorModel p) async {
    if (p.id == null) return;
    await widget.syncService.eliminarProveedor(p.id!);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Proveedor eliminado por completo')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Proveedores'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar',
            onPressed: _sincronizar,
          ),
        ],
      ),
      body: StreamBuilder<List<ProveedorModel>>(
        stream: widget.syncService.watchAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No hay proveedores. ¡Agrega uno!'),
            );
          }

          final lista = snapshot.data!;
          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, i) {
              final p = lista[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: Icon(
                    p.sincronizado ? Icons.cloud_done : Icons.cloud_off,
                    color: p.sincronizado ? Colors.green : Colors.orange,
                  ),
                  title: Text(p.nombre),
                  subtitle: Text('${p.producto} • ${p.telefono}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await widget.syncService.toggleActivo(p);
                        },
                        child: Chip(
                          label: Text(p.activo ? 'Activo' : 'Inactivo'),
                          backgroundColor:
                              p.activo ? Colors.green[100] : Colors.red[100],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProveedorScreen(
                              db: widget.db,
                              syncService: widget.syncService,
                              proveedor: p,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _eliminar(p),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddProveedorScreen(
              db: widget.db,
              syncService: widget.syncService,
            ),
          ),
        ),
      ),
    );
  }
}