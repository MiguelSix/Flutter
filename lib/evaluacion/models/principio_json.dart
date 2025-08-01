
final class PrincipioJson {
  final String nombre;
  final String benchmarkComportamiento;
  final String benchmarkPorNivel;
  final String cargo;
  final String preguntas;
  final Map<String, String> calificaciones;
  final List<String> comportamientos;

  const PrincipioJson({
    required this.nombre,
    required this.benchmarkComportamiento,
    required this.benchmarkPorNivel,
    required this.cargo,
    required this.preguntas,
    required this.calificaciones,
    required this.comportamientos,
  });

  factory PrincipioJson.fromJson(Map<String, dynamic> json) {
    return PrincipioJson(
      nombre: json['PRINCIPIOS'] ?? '',
      benchmarkComportamiento: json['BENCHMARK DE COMPORTAMIENTOS'] ?? '',
      benchmarkPorNivel: json['BENCHMARK POR NIVEL'] ?? '',
      cargo: json['CARGO'] ?? '',
      preguntas: json['GUÍA DE PREGUNTAS'] ?? '',
      calificaciones: {
        'C1': json['C1'] ?? '',
        'C2': json['C2'] ?? '',
        'C3': json['C3'] ?? '',
        'C4': json['C4'] ?? '',
        'C5': json['C5'] ?? '',
      },
      comportamientos: json['comportamientos'] != null
          ? List<String>.from(json['comportamientos'])
          : [],
    );
  }

  PrincipioJson copyWith({
    String? nombre,
    String? benchmarkComportamiento,
    String? benchmarkPorNivel,
    String? cargo,
    String? preguntas,
    Map<String, String>? calificaciones,
    List<String>? comportamientos,
  }) {
    return PrincipioJson(
      nombre: nombre ?? this.nombre,
      benchmarkComportamiento: benchmarkComportamiento ?? this.benchmarkComportamiento,
      benchmarkPorNivel: benchmarkPorNivel ?? this.benchmarkPorNivel,
      cargo: cargo ?? this.cargo,
      preguntas: preguntas ?? this.preguntas,
      calificaciones: calificaciones ?? this.calificaciones,
      comportamientos: comportamientos ?? this.comportamientos,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrincipioJson &&
        other.nombre == nombre &&
        other.benchmarkComportamiento == benchmarkComportamiento &&
        other.benchmarkPorNivel == benchmarkPorNivel &&
        other.cargo == cargo &&
        other.preguntas == preguntas &&
        other.calificaciones == calificaciones &&
        other.comportamientos == comportamientos;
  }

  @override
  int get hashCode =>
      nombre.hashCode ^
      benchmarkComportamiento.hashCode ^
      benchmarkPorNivel.hashCode ^
      cargo.hashCode ^
      preguntas.hashCode ^
      calificaciones.hashCode ^
      comportamientos.hashCode;
}