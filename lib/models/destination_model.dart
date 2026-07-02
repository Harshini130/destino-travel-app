class CuisineModel {
  final String name;
  final String imageUrl;
  final String tag;
  final String description;
  final String recommendedPlace;

  CuisineModel({
    required this.name,
    required this.imageUrl,
    required this.tag,
    required this.description,
    required this.recommendedPlace,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'tag': tag,
      'description': description,
      'recommendedPlace': recommendedPlace,
    };
  }

  factory CuisineModel.fromMap(Map<String, dynamic> map) {
    return CuisineModel(
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      tag: map['tag'] ?? '',
      description: map['description'] ?? '',
      recommendedPlace: map['recommendedPlace'] ?? '',
    );
  }
}

class DestinationModel {
  final String id;
  final String name;
  final String continent;
  final String imageUrl;
  final String description;
  final double rating;
  final double pricePerNight;
  final String location;
  final String details;
  final List<String> activities;
  final List<CuisineModel> localCuisine;

  DestinationModel({
    required this.id,
    required this.name,
    required this.continent,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.pricePerNight,
    required this.location,
    required this.details,
    required this.activities,
    required this.localCuisine,
  });

  DestinationModel copyWith({
    String? id,
    String? name,
    String? continent,
    String? imageUrl,
    String? description,
    double? rating,
    double? pricePerNight,
    String? location,
    String? details,
    List<String>? activities,
    List<CuisineModel>? localCuisine,
  }) {
    return DestinationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      continent: continent ?? this.continent,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      rating: rating ?? this.rating,
      pricePerNight: pricePerNight ?? this.pricePerNight,
      location: location ?? this.location,
      details: details ?? this.details,
      activities: activities ?? this.activities,
      localCuisine: localCuisine ?? this.localCuisine,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'continent': continent,
      'imageUrl': imageUrl,
      'description': description,
      'rating': rating,
      'pricePerNight': pricePerNight,
      'location': location,
      'details': details,
      'activities': activities,
      'localCuisine': localCuisine.map((c) => c.toMap()).toList(),
    };
  }

  factory DestinationModel.fromMap(Map<String, dynamic> map) {
    return DestinationModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      continent: map['continent'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      pricePerNight: (map['pricePerNight'] ?? 0.0).toDouble(),
      location: map['location'] ?? '',
      details: map['details'] ?? '',
      activities: List<String>.from(map['activities'] ?? []),
      localCuisine: (map['localCuisine'] as List<dynamic>?)
              ?.map((c) => CuisineModel.fromMap(c))
              .toList() ??
          [],
    );
  }
}
