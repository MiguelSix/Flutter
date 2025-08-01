import 'principio.dart';

class Dimension {
  final String id;
  final String nombre;
  final double promedioGeneral;
  final List<Principio> principios;

  Dimension({
    required this.id,
    required this.nombre,
    required this.promedioGeneral,
    required this.principios,
  });

  Dimension copyWith({String? id, String? nombre, double? promedioGeneral, List<Principio>? principios}) {
    return Dimension(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      promedioGeneral: promedioGeneral ?? this.promedioGeneral,
      principios: principios ?? this.principios
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Dimension &&
      other.id == id &&
      other.nombre == nombre &&
      other.promedioGeneral == promedioGeneral &&
      other.principios == principios;
  }

  @override
  int get hashCode =>
    id.hashCode ^
    nombre.hashCode ^
    promedioGeneral.hashCode ^
    principios.hashCode;

}