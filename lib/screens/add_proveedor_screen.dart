import 'package:flutter/material.dart';
import 'package:proveedores/database/app_database.dart';
import 'package:proveedores/models/proveedor.dart'; 
import 'package:proveedores/services/sync_service.dart';

class AddProveedorScreen extends StatefulWidget {
  final AppDatabase db;
  final SyncService syncService; 

  const AddProveedorScreen({
    super.key, 
    required this.db, 
    required this.syncService, 
  });
  
  @override
  State<AddProveedorScreen> createState() => _AddProveedorScreenState();
}

class _AddProveedorScreenState extends State<AddProveedorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _productoCtrl = TextEditingController();

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _telefonoCtrl.dispose();
    _productoCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    
    final nuevoProveedor = ProveedorModel(
      nombre: _nombreCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      producto: _productoCtrl.text.trim(),
      activo: true,
      sincronizado: false, 
      creadoEn: DateTime.now(),
    );

    await widget.syncService.addProveedor(nuevoProveedor);
    
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Proveedor')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(labelText: 'Nombre del proveedor'),
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefonoCtrl,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              keyboardType: TextInputType.phone,
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _productoCtrl,
              decoration: const InputDecoration(labelText: 'Producto que suministra'),
              validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _guardar,
              icon: const Icon(Icons.save),
              label: const Text('Guardar'),
            ),
          ]),
        ),
      ),
    );
  }
}