class GuideModel {
  final String id;
  final String name;
  final String avatarUrl;
  final String languages;
  final double rating;
  final bool verified;
  final double pricePerDay;
  final String bio;

  GuideModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.languages,
    required this.rating,
    required this.verified,
    required this.pricePerDay,
    required this.bio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'avatarUrl': avatarUrl,
      'languages': languages,
      'rating': rating,
      'verified': verified,
      'pricePerDay': pricePerDay,
      'bio': bio,
    };
  }

  factory GuideModel.fromMap(Map<String, dynamic> map) {
    return GuideModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      languages: map['languages'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      verified: map['verified'] ?? false,
      pricePerDay: (map['pricePerDay'] ?? 0.0).toDouble(),
      bio: map['bio'] ?? '',
    );
  }
}
