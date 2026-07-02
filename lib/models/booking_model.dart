import 'destination_model.dart';
import 'hotel_model.dart';
import 'guide_model.dart';

class BookingModel {
  final String id;
  final DestinationModel destination;
  final HotelModel? hotel;
  final GuideModel? guide;
  final DateTime startDate;
  final DateTime endDate;
  final double totalAmount;
  final String status; // 'pending', 'confirmed', 'completed'
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.destination,
    this.hotel,
    this.guide,
    required this.startDate,
    required this.endDate,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'destination': destination.toMap(),
      'hotel': hotel?.toMap(),
      'guide': guide?.toMap(),
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'totalAmount': totalAmount,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] ?? '',
      destination: DestinationModel.fromMap(map['destination']),
      hotel: map['hotel'] != null ? HotelModel.fromMap(map['hotel']) : null,
      guide: map['guide'] != null ? GuideModel.fromMap(map['guide']) : null,
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      totalAmount: (map['totalAmount'] ?? 0.0).toDouble(),
      status: map['status'] ?? 'pending',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
