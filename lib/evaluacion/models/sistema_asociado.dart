class SistemaAsociado {
  final String id;
  final String nombre;

  SistemaAsociado({
    required this.id,
    required this.nombre,
  });

  factory SistemaAsociado.fromJson(Map<String, dynamic> json) {
    return SistemaAsociado(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
    };
  }

  SistemaAsociado copyWith({String? id, String? nombre}) {
    return SistemaAsociado(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SistemaAsociado &&
        other.id == id &&
        other.nombre == nombre;
  }

  @override
  int get hashCode => id.hashCode ^ nombre.hashCode;

  @override
  String toString() {
    return 'SistemaAsociado{id: $id, nombre: $nombre}';
  }
}