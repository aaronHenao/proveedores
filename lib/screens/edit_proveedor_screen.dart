import 'package:flutter/material.dart';
import 'package:proveedores/database/app_database.dart';
import 'package:proveedores/models/proveedor.dart';
import 'package:proveedores/services/sync_service.dart';

class EditProveedorScreen extends StatefulWidget {
  final AppDatabase db;
  final SyncService syncService; 
  final ProveedorModel proveedor;

  const EditProveedorScreen({
    super.key, 
    required this.db, 
    required this.syncService, 
    required this.proveedor,
  });

  @override
  State<EditProveedorScreen> createState() => _EditProveedorScreenState();
}

class _EditProveedorScreenState extends State<EditProveedorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _telefonoCtrl;
  late final TextEditingController _productoCtrl;

  @override
  void initState() {
    super.initState();
    _nombreCtrl = TextEditingController(text: widget.proveedor.nombre);
    _telefonoCtrl = TextEditingController(text: widget.proveedor.telefono);
    _productoCtrl = TextEditingController(text: widget.proveedor.producto);
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _telefonoCtrl.dispose();
    _productoCtrl.dispose();
    super.dispose();
  }

  Future<void> _actualizar() async {
    if (!_formKey.currentState!.validate()) return;

    await widget.syncService.editProveedor(widget.proveedor.copyWith(
      nombre: _nombreCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      producto: _productoCtrl.text.trim(),
    ));

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Proveedor')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefonoCtrl,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _productoCtrl,
              decoration: const InputDecoration(labelText: 'Producto'),
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _actualizar,
              icon: const Icon(Icons.update),
              label: const Text('Actualizar'),
            ),
          ]),
        ),
      ),
    );
  }
}