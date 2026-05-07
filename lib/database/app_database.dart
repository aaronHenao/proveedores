import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:proveedores/models/proveedor.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Proveedores extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get telefono => text()();
  TextColumn get producto => text()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  BoolColumn get sincronizado => boolean().withDefault(const Constant(false))();
  DateTimeColumn get creadoEn => dateTime()();
}

@DriftDatabase(tables: [Proveedores])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'proveedores_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
      ),
    );
  }

  ProveedorModel _mapProveedoresToModel(Proveedore row) {
    return ProveedorModel(
      id: row.id,
      nombre: row.nombre,
      telefono: row.telefono,
      producto: row.producto,
      activo: row.activo,
      sincronizado: row.sincronizado,
      creadoEn: row.creadoEn,
    );
  }


  ProveedoresCompanion _modelToCompanion(ProveedorModel p) {
    return ProveedoresCompanion(
      id: p.id != null ? Value(p.id!) : const Value.absent(),
      nombre: Value(p.nombre),
      telefono: Value(p.telefono),
      producto: Value(p.producto),
      activo: Value(p.activo),
      sincronizado: Value(p.sincronizado),
      creadoEn: Value(p.creadoEn),
    );
  }


  Stream<List<ProveedorModel>> watchAll() => 
      select(proveedores).watch().map((rows) => rows.map(_mapProveedoresToModel).toList());


  Future<ProveedorModel> insertar(ProveedorModel p) async {
    final insertedId = await into(proveedores).insert(
      ProveedoresCompanion.insert(
        nombre: p.nombre,
        telefono: p.telefono,
        producto: p.producto,
        activo: Value(p.activo),
        sincronizado: Value(p.sincronizado), 
        creadoEn: p.creadoEn,
      ),
    );
    return p.copyWith(id: insertedId);
  }


  Future<bool> actualizar(ProveedorModel p) async {
    if (p.id == null) return false;
    
    final companion = _modelToCompanion(p.copyWith(sincronizado: false));
    
    return await update(proveedores).replace(companion);
  }

  
  Future<int> eliminar(int id) =>
      (delete(proveedores)..where((t) => t.id.equals(id))).go();

  Future<List<ProveedorModel>> getPendingSync() async {
    final rows = await (select(proveedores)..where((t) => t.sincronizado.equals(false))).get();
    return rows.map(_mapProveedoresToModel).toList();
  }

  // Marcar como sincronizado (cuando Firestore confirma la subida)
  Future<void> marcarSincronizado(int id) =>
      (update(proveedores)..where((t) => t.id.equals(id)))
          .write(const ProveedoresCompanion(sincronizado: Value(true)));
}