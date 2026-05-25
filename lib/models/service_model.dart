class ServiceModel {
  final int? id;
  final String name;
  final double price;
  final int duration;
  final String imageUrl;
  final String description;

  ServiceModel({
    this.id,
    required this.name,
    required this.price,
    required this.duration,
    required this.imageUrl,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'duration': duration,
      'image_url': imageUrl,
      'description': description,
    };
  }
}