import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proveedores/models/proveedor.dart';

class RemoteService {
  final CollectionReference _col = FirebaseFirestore.instance.collection(
    'Isabella',
  );

  Future<void> guardar(ProveedorModel p) async {
    if (p.id == null)
      throw Exception(
        "No se puede subir a Firestore un proveedor sin ID local.",
      );

    await _col.doc(p.id.toString()).set(p.toFirestore());
  }

  Future<void> eliminar(int id) async {
    await _col.doc(id.toString()).delete();
  }

  Future<void> actualizar(ProveedorModel p) async {
    if (p.id == null) return;

    await _col.doc(p.id.toString()).update({
      'nombre': p.nombre,
      'telefono': p.telefono,
      'producto': p.producto,
      'activo': p.activo,
    });
  }

  Future<List<ProveedorModel>> fetchProveedores() async {
    try {
      final QuerySnapshot querySnapshot = await _col.get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        final int localId = data['id'] ?? int.tryParse(doc.id) ?? 0;

        return ProveedorModel.fromFirestore(data, id: localId);
      }).toList();
    } catch (e) {
      print('Error al traer datos de Firestore: $e');
      rethrow;
    }
  }
}
