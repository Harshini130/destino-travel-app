class HotelModel {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final double pricePerNight;
  final List<String> amenities;
  final int reviewsCount;

  HotelModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.pricePerNight,
    required this.amenities,
    required this.reviewsCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'pricePerNight': pricePerNight,
      'amenities': amenities,
      'reviewsCount': reviewsCount,
    };
  }

  factory HotelModel.fromMap(Map<String, dynamic> map) {
    return HotelModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      pricePerNight: (map['pricePerNight'] ?? 0.0).toDouble(),
      amenities: List<String>.from(map['amenities'] ?? []),
      reviewsCount: map['reviewsCount'] ?? 0,
    );
  }
}
