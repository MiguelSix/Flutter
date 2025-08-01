import 'comportamiento.dart';

class Principio {
  final String id;
  final String dimensionId;
  final String nombre;
  final double promedioGeneral;
  final List<Comportamiento> comportamientos;

  Principio({
    required this.id,
    required this.dimensionId,
    required this.nombre,
    required this.promedioGeneral,
    required this.comportamientos,
  });

  Principio copyWith({String? id, String? dimensionId, String? nombre, double? promedioGeneral, List<Comportamiento>? comportamientos}) {
    return Principio(
      id: id ?? this.id,
      dimensionId: dimensionId ?? this.dimensionId,
      nombre: nombre ?? this.nombre,
      promedioGeneral: promedioGeneral ?? this.promedioGeneral,
      comportamientos: comportamientos ?? this.comportamientos
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Principio &&
      other.id == id &&
      other.dimensionId == dimensionId &&
      other.nombre == nombre &&
      other.promedioGeneral == promedioGeneral &&
      other.comportamientos == comportamientos;
  }

  @override
  int get hashCode =>
    id.hashCode ^
    dimensionId.hashCode ^
    nombre.hashCode ^
    promedioGeneral.hashCode ^
    comportamientos.hashCode;

}