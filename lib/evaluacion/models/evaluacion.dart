class Evaluacion {
  final String id;
  final String empresaId;
  final String asociadoId;
  final DateTime fecha;

  const Evaluacion({
    required this.id,
    required this.empresaId,
    required this.asociadoId,
    required this.fecha,
  });

  factory Evaluacion.fromMap(Map<String, dynamic> map) {
    return Evaluacion(
      id: map['id'] as String,
      empresaId: map['empresa_id'] as String,
      asociadoId: map['asociado_id'] as String,
      fecha: DateTime.parse(map['fecha'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'empresa_id': empresaId,
      'asociado_id': asociadoId,
      'fecha': fecha.toIso8601String(),
    };
  }

  Evaluacion copyWith({String? id, String? empresaId, String? asociadoId, DateTime? fecha}) {
    return Evaluacion(
      id: id ?? this.id,
      empresaId: empresaId ?? this.empresaId,
      asociadoId: asociadoId ?? this.asociadoId,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Evaluacion &&
      other.id == id &&
      other.empresaId == empresaId &&
      other.asociadoId == asociadoId &&
      other.fecha == fecha;
  }

  @override
  int get hashCode =>
    id.hashCode ^
    empresaId.hashCode ^
    asociadoId.hashCode ^
    fecha.hashCode;
}