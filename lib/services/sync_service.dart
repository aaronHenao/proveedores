import 'package:proveedores/database/app_database.dart';
import 'package:proveedores/models/proveedor.dart';
import 'remote_service.dart';

class SyncService {
  final AppDatabase localDb;
  final RemoteService remoteService;

  SyncService({
    required this.localDb,
    required this.remoteService,
  });

  Stream<List<ProveedorModel>> watchAll() {
    return localDb.watchAll();
  }

  Future<void> loadInitialData() async {
    await refreshFromRemote();
    await syncPendingCards();
  }

  Future<ProveedorModel> addProveedor(ProveedorModel proveedor) async {
    final insercionLocal = proveedor.copyWith(sincronizado: false);
    
    final proveedorInsertado = await localDb.insertar(insercionLocal);

    try {
      await remoteService.guardar(proveedorInsertado);
      await localDb.marcarSincronizado(proveedorInsertado.id!);
      return proveedorInsertado.copyWith(sincronizado: true);
    } catch (e) {
      print('Error al guardar nuevo en Firebase: $e');
      return proveedorInsertado;
    }
  }

  Future<void> toggleActivo(ProveedorModel p) async {
    if (p.id == null) return;

    final nuevoEstadoActivo = !p.activo;
    final modeloActualizado = p.copyWith(activo: nuevoEstadoActivo, sincronizado: false);

    await localDb.actualizar(modeloActualizado);

    try {
      await remoteService.guardar(modeloActualizado);
      await localDb.marcarSincronizado(p.id!);
    } catch (e) {
      print('Error al cambiar estado en Firebase: $e');
    }
  }

  Future<void> editProveedor(ProveedorModel p) async {
    if (p.id == null) return;

    final modeloActualizado = p.copyWith(sincronizado: false);
    await localDb.actualizar(modeloActualizado);

    try {
      await remoteService.actualizar(modeloActualizado);
      await localDb.marcarSincronizado(p.id!);
    } catch (e) {
      print('Error al actualizar cambios en Firebase: $e');
    }
  }

  Future<void> eliminarProveedor(int id) async {
    await localDb.eliminar(id);

    try {
      await remoteService.eliminar(id);
    } catch (e) {
      print('Error al eliminar en Firebase: $e');
    }
  }

  Future<void> refreshFromRemote() async {
    try {
      final List<ProveedorModel> remoteData = await remoteService.fetchProveedores();
      for (final p in remoteData) {
        await localDb.actualizar(p.copyWith(sincronizado: true));
      }
    } catch (e) {
      print('Error al refrescar datos desde Firebase: $e');
    }
  }

  Future<void> syncPendingCards() async {
    try {
      final pending = await localDb.getPendingSync();
      if (pending.isEmpty) return;

      for (final p in pending) {
        await remoteService.guardar(p);
        await localDb.marcarSincronizado(p.id!);
      }
    } catch (e) {
      print('Error en la subida en lote de pendientes: $e');
    }
  }

  Future<String> sincronizar() async {
    try {
      final pendientes = await localDb.getPendingSync();
      
      if (pendientes.isEmpty) {
        await refreshFromRemote();
        return 'Todo está al día. Sincronizado con la nube.';
      }

      for (final p in pendientes) {
        await remoteService.guardar(p);
        await localDb.marcarSincronizado(p.id!);
      }
      
      return 'Sincronización exitosa (${pendientes.length} registros)';
    } catch (e) {
      print('Error en sincronización manual: $e');
      return 'No se pudo conectar con el servidor. Los cambios se guardaron de manera local.';
    }
  }
}