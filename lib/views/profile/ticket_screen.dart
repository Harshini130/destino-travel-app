import 'package:flutter/material.dart';
import '../../models/booking_model.dart';
import '../../core/constants/colors.dart';

class DigitalTicketScreen extends StatelessWidget {
  final BookingModel booking;

  const DigitalTicketScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final dest = booking.destination;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Boarding Pass'),
        backgroundColor: AppColors.obsidianBackground,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        alignment: Alignment.center,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardObsidian,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.15),
                      blurRadius: 25,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    // Header Banner
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.airplane_ticket, color: Colors.white, size: 24),
                              SizedBox(width: 8),
                              Text(
                                'DESTINO BOARDING PASS',
                                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.0),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              booking.status.toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Passenger & Trip Summary info
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            label1: 'DESTINATION', value1: dest.name,
                            label2: 'TERRITORY', value2: dest.location,
                          ),
                          const SizedBox(height: 20),
                          _buildDetailRow(
                            label1: 'START DATE', value1: '${booking.startDate.day}/${booking.startDate.month}/${booking.startDate.year}',
                            label2: 'END DATE', value2: '${booking.endDate.day}/${booking.endDate.month}/${booking.endDate.year}',
                          ),
                          const SizedBox(height: 20),
                          _buildDetailRow(
                            label1: 'GATE PASS', value1: 'T-12 GATE B',
                            label2: 'TOTAL AMOUNT', value2: '₹${booking.totalAmount.toStringAsFixed(2)}',
                          ),
                        ],
                      ),
                    ),

                    Row(
                      children: List.generate(30, (index) {
                        return Expanded(
                          child: Container(
                            height: 2,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            color: Colors.white.withOpacity(0.15),
                          ),
                        );
                      }),
                    ),

                    // Barcode section
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                      child: Column(
                        children: [
                          const Text('SCAN FOR CHECK-IN', style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                          const SizedBox(height: 12),
                          Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(45, (index) {
                                final isDark = (index % 3 == 0 || index % 5 == 0 || index % 7 == 0);
                                final width = (index % 4 == 0) ? 3.0 : 1.5;
                                return Container(
                                  width: width,
                                  color: isDark ? AppColors.textSecondary : Colors.transparent,
                                  margin: const EdgeInsets.symmetric(horizontal: 1.2),
                                );
                              }),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(booking.id.toUpperCase(), style: const TextStyle(color: AppColors.textMuted, fontSize: 10, letterSpacing: 2.0)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label1,
    required String value1,
    required String label2,
    required String value2,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label1, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              Text(value1, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label2, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              Text(value2, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }
}
