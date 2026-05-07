import 'package:cloud_firestore/cloud_firestore.dart';

class ProveedorModel {
  final int? id;
  final String nombre;
  final String telefono;
  final String producto;
  final bool activo;
  final bool sincronizado;
  final DateTime creadoEn;

  ProveedorModel({
    this.id,
    required this.nombre,
    required this.telefono,
    required this.producto,
    this.activo = true,
    this.sincronizado = false,
    required this.creadoEn,
  });

  ProveedorModel copyWith({
    int? id,
    String? nombre,
    String? telefono,
    String? producto,
    bool? activo,
    bool? sincronizado,
    DateTime? creadoEn,
  }) {
    return ProveedorModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      telefono: telefono ?? this.telefono,
      producto: producto ?? this.producto,
      activo: activo ?? this.activo,
      sincronizado: sincronizado ?? this.sincronizado,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'nombre': nombre,
      'telefono': telefono,
      'producto': producto,
      'activo': activo,
      'creadoEn': creadoEn.toIso8601String(), 
    };
  }

  factory ProveedorModel.fromFirestore(Map<String, dynamic> map, {required int id}) {
    return ProveedorModel(
      id: id,
      nombre: map['nombre'] as String? ?? '',
      telefono: map['telefono'] as String? ?? '',
      producto: map['producto'] as String? ?? '',
      activo: map['activo'] as bool? ?? true,
      sincronizado: true,
      creadoEn: map['creadoEn'] != null 
          ? DateTime.parse(map['creadoEn'] as String) 
          : DateTime.now(),
    );
  }
}