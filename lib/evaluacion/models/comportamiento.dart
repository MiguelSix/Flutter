class Comportamiento {
  String nombre;
  final double promedioEjecutivo;
  final double promedioGerente;
  final double promedioMiembro;

  Comportamiento({
    required this.nombre,
    required this.promedioEjecutivo,
    required this.promedioGerente,
    required this.promedioMiembro, required List<String> sistemasasociados, required String cargo, required String principioId, required String id,
  });

  Comportamiento copyWith({double? promedioEjecutivo, double? promedioGerente, double? promedioMiembro}) {
    return Comportamiento(
      promedioEjecutivo: promedioEjecutivo ?? this.promedioEjecutivo,
      promedioGerente: promedioGerente ?? this.promedioGerente,
      promedioMiembro: promedioMiembro ?? this.promedioMiembro, nombre: '', sistemasasociados: [], cargo: '', principioId: '', id: ''
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Comportamiento &&
      other.promedioEjecutivo == promedioEjecutivo &&
      other.promedioGerente == promedioGerente &&
      other.promedioMiembro == promedioMiembro;
  }

  @override
  int get hashCode =>
    promedioEjecutivo.hashCode ^
    promedioGerente.hashCode ^
    promedioMiembro.hashCode;

}