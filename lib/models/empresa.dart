import 'dart:convert';

class Empresa {
  final String id;
  final String nombre;
  final String representante;
  final String telefono;
  final String correo;
  final String categoria; // Plan
  final String estado;
  final String logo;
  final String proximoPago;
  final List<Map<String, dynamic>> pagos;

  Empresa({
    required this.id,
    required this.nombre,
    required this.representante,
    required this.telefono,
    required this.correo,
    required this.categoria,
    required this.estado,
    required this.logo,
    required this.proximoPago,
    required this.pagos,
  });

  Empresa copyWith({
    String? id,
    String? nombre,
    String? representante,
    String? telefono,
    String? correo,
    String? categoria,
    String? estado,
    String? logo,
    String? proximoPago,
    List<Map<String, dynamic>>? pagos,
  }) {
    return Empresa(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      representante: representante ?? this.representante,
      telefono: telefono ?? this.telefono,
      correo: correo ?? this.correo,
      categoria: categoria ?? this.categoria,
      estado: estado ?? this.estado,
      logo: logo ?? this.logo,
      proximoPago: proximoPago ?? this.proximoPago,
      pagos: pagos ?? this.pagos,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'representante': representante,
      'telefono': telefono,
      'correo': correo,
      'categoria': categoria,
      'estado': estado,
      'logo': logo,
      'proximoPago': proximoPago,
      'pagos': pagos,
    };
  }

  factory Empresa.fromMap(Map<String, dynamic> map) {
    return Empresa(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      representante: map['representante'] ?? '',
      telefono: map['telefono'] ?? '',
      correo: map['correo'] ?? '',
      categoria: map['categoria'] ?? '',
      estado: map['estado'] ?? 'Activo',
      logo: map['logo'] ?? '',
      proximoPago: map['proximoPago'] ?? '',
      pagos: List<Map<String, dynamic>>.from(map['pagos'] ?? []),
    );
  }

  String toJson() => json.encode(toMap());
  factory Empresa.fromJson(String source) => Empresa.fromMap(json.decode(source));
}
