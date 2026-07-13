class Plant {
  final String id;
  final String name;
  final String familia;
  final String description;
  final int precio;
  final String imageUrl; // Guardará el nombre del archivo (ej: 'monstera.jpg')

  Plant({
    required this.id,
    required this.name,
    required this.familia,
    required this.description,
    required this.precio,
    required this.imageUrl,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Sin nombre',
      familia: json['familia']?.toString() ?? 'Sin familia',
      description: json['description']?.toString() ?? 'Sin descripción.',
      precio: json['precio'] as int? ?? 0,
      imageUrl: json['image']?.toString() ?? '', // Lee el nombre genérico de tu API
    );
  }
}
