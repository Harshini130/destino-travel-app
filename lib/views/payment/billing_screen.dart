import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import 'payment_screen.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final dest = state.selectedDestination;
    final hotel = state.selectedHotel;
    final guide = state.selectedGuide;
    final days = state.bookingDurationInDays;

    if (dest == null) {
      return const Scaffold(body: Center(child: Text('No destination chosen.')));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Billing & Reservation Summary'),
        backgroundColor: AppColors.obsidianBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Destination Summary Header Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardObsidian,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primaryPurple.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(dest.imageUrl, width: 70, height: 70, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dest.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 2),
                          Text(dest.location, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                          const SizedBox(height: 6),
                          Text('Package Base: ₹${dest.pricePerNight.toStringAsFixed(0)}/night', style: const TextStyle(color: AppColors.lightPurpleAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Interactive Hotel Stay Duration Counter Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardObsidian,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.lightPurpleAccent.withOpacity(0.4)),
                  boxShadow: [BoxShadow(color: AppColors.primaryPurple.withOpacity(0.2), blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.hotel, color: AppColors.lightPurpleAccent, size: 20),
                        SizedBox(width: 8),
                        Text('Hotel Stay Duration Adjustment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text('Adjust total nights to stay in hotel for automatic rate calculation:', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('$days ${days == 1 ? 'Night' : 'Nights'} Stay', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        Row(
                          children: [
                            IconButton(
                              style: IconButton.styleFrom(backgroundColor: AppColors.obsidianBackground),
                              icon: const Icon(Icons.remove, color: AppColors.lightPurpleAccent),
                              onPressed: () {
                                if (days > 1) state.setStayDuration(days - 1);
                              },
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.primaryPurple,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text('$days', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            ),
                            IconButton(
                              style: IconButton.styleFrom(backgroundColor: AppColors.obsidianBackground),
                              icon: const Icon(Icons.add, color: AppColors.lightPurpleAccent),
                              onPressed: () {
                                state.setStayDuration(days + 1);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Text('Selected Accommodations & Guides', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),

              // Lodging Item
              _buildSummaryLine(
                title: hotel != null ? hotel.name : 'Standard Luxury Resort',
                subtitle: hotel != null ? '₹${hotel.pricePerNight.toStringAsFixed(0)}/night × $days nights' : 'Included in package',
                amount: hotel != null ? hotel.pricePerNight * days : 0.0,
                icon: Icons.hotel,
              ),
              const SizedBox(height: 10),

              // Guide Item
              if (guide != null) ...[
                _buildSummaryLine(
                  title: 'Private Guide: ${guide.name}',
                  subtitle: '₹${guide.pricePerDay.toStringAsFixed(0)}/day × $days days',
                  amount: guide.pricePerDay * days,
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 10),
              ],

              const SizedBox(height: 20),
              const Text('Invoice Financial Breakdown (₹)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardObsidian,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    _buildInvoiceRow('Subtotal Rate ($days nights)', '₹${state.cartSubtotal.toStringAsFixed(2)}'),
                    const SizedBox(height: 10),
                    _buildInvoiceRow('GST Tax (12%)', '₹${state.cartTax.toStringAsFixed(2)}'),
                    const SizedBox(height: 10),
                    _buildInvoiceRow('Platform Processing Fee', '₹${state.cartProcessingFee.toStringAsFixed(2)}'),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(color: AppColors.textMuted),
                    ),
                    _buildInvoiceRow('Total Invoice Amount', '₹${state.cartTotal.toStringAsFixed(2)}', isTotal: true),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PaymentScreen()));
                  },
                  child: Text('PROCEED TO PAY ₹${state.cartTotal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryLine({required String title, required String subtitle, required double amount, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardObsidian,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryPurple.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.lightPurpleAccent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
              ],
            ),
          ),
          if (amount > 0)
            Text('₹${amount.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildInvoiceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isTotal ? Colors.white : AppColors.textSecondary, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 15 : 13)),
        Text(value, style: TextStyle(color: isTotal ? AppColors.lightPurpleAccent : Colors.white, fontWeight: FontWeight.bold, fontSize: isTotal ? 17 : 13)),
      ],
    );
  }
}
