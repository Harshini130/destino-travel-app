import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/booking_model.dart';
import '../models/destination_model.dart';
import '../models/hotel_model.dart';
import '../models/guide_model.dart';

class BookingController {
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  static final List<BookingModel> _mockBookings = [];

  bool get isFirebaseEnabled {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  // Calculate Subtotal (Destino package + Hotel per night + Guide per day)
  double calculateSubtotal({
    required DestinationModel destination,
    HotelModel? hotel,
    GuideModel? guide,
    required int days,
  }) {
    double total = destination.pricePerNight * days;
    if (hotel != null) {
      total += (hotel.pricePerNight * days);
    }
    if (guide != null) {
      total += (guide.pricePerDay * days);
    }
    return total;
  }

  // Calculate 12% GST Tax
  double calculateTax(double subtotal) {
    return subtotal * 0.12;
  }

  // Processing Fee in ₹ (₹450 fixed processing fee)
  double get processingFee => 450.0;

  // Calculate Final Amount
  double calculateTotalAmount({
    required DestinationModel destination,
    HotelModel? hotel,
    GuideModel? guide,
    required int days,
  }) {
    final subtotal = calculateSubtotal(destination: destination, hotel: hotel, guide: guide, days: days);
    final tax = calculateTax(subtotal);
    return subtotal + tax + processingFee;
  }

  // Create Booking with Instant Fallback
  Future<BookingModel> createBooking({
    required String userId,
    required DestinationModel destination,
    HotelModel? hotel,
    GuideModel? guide,
    required DateTime startDate,
    required DateTime endDate,
    required double totalAmount,
  }) async {
    final booking = BookingModel(
      id: 'book_${DateTime.now().millisecondsSinceEpoch}',
      destination: destination,
      hotel: hotel,
      guide: guide,
      startDate: startDate,
      endDate: endDate,
      totalAmount: totalAmount,
      status: 'pending',
      createdAt: DateTime.now(),
    );

    _mockBookings.add(booking);

    if (isFirebaseEnabled) {
      try {
        final map = booking.toMap();
        map['userId'] = userId;
        _firestore.collection('bookings').doc(booking.id).set(map).timeout(const Duration(seconds: 2), onTimeout: () {});
      } catch (_) {}
    }

    await Future.delayed(const Duration(milliseconds: 300));
    return booking;
  }

  // Get User Booking History with Instant Fallback
  Future<List<BookingModel>> getBookingHistory(String userId) async {
    if (isFirebaseEnabled) {
      try {
        final query = await _firestore
            .collection('bookings')
            .where('userId', isEqualTo: userId)
            .orderBy('createdAt', descending: true)
            .get()
            .timeout(const Duration(seconds: 2));

        return query.docs.map((doc) => BookingModel.fromMap(doc.data())).toList();
      } catch (_) {}
    }

    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_mockBookings);
  }
}
