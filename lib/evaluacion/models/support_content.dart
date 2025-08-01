class SupportContent {
  final List<Map<String, dynamic>> dimensiones;
  SupportContent({required this.dimensiones});

  factory SupportContent.fromMap(Map<String, dynamic> map) {
    return SupportContent(
      dimensiones: List<Map<String, dynamic>>.from(map['dimensiones']),
    );
  }
}