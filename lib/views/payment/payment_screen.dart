import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import '../profile/ticket_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  int _selectedPaymentMethod = 0; // 0: Card, 1: UPI

  // Card details
  String _cardNumber = '•••• •••• •••• 4242';
  String _expiryDate = '12/28';
  String _cardHolder = 'EXPLORER USER';

  // UPI details
  int _selectedUPIApp = 0; // 0: GPay, 1: PhonePe, 2: Paytm, 3: Custom ID
  final _upiIdController = TextEditingController(text: 'destino@upi');

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Gateway'),
        backgroundColor: AppColors.obsidianBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Payment Method Segmented Selector Tabs
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.cardObsidian,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedPaymentMethod = 0),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: _selectedPaymentMethod == 0 ? AppColors.primaryPurple : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.credit_card, size: 18, color: _selectedPaymentMethod == 0 ? Colors.white : AppColors.textMuted),
                                const SizedBox(width: 8),
                                Text(
                                  'Card Payment',
                                  style: TextStyle(
                                    color: _selectedPaymentMethod == 0 ? Colors.white : AppColors.textSecondary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedPaymentMethod = 1),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: _selectedPaymentMethod == 1 ? AppColors.primaryPurple : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.qr_code_scanner, size: 18, color: _selectedPaymentMethod == 1 ? Colors.white : AppColors.textMuted),
                                const SizedBox(width: 8),
                                Text(
                                  'UPI Payment',
                                  style: TextStyle(
                                    color: _selectedPaymentMethod == 1 ? Colors.white : AppColors.textSecondary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // SECTION 1: CARD PAYMENT VIEW
                if (_selectedPaymentMethod == 0) ...[
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4C1D95), Color(0xFF1E1B4B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryPurple.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('DESTINO CARD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                            const Icon(Icons.credit_card, color: Colors.white, size: 28),
                          ],
                        ),
                        const SizedBox(height: 30),
                        Text(_cardNumber, style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 3.0, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('CARD HOLDER', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                                Text(_cardHolder, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('EXPIRES', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                                Text(_expiryDate, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  const Text('Card Information', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Card Holder Name',
                      labelStyle: const TextStyle(color: AppColors.textMuted),
                      filled: true,
                      fillColor: AppColors.cardObsidian,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                    onChanged: (val) => setState(() => _cardHolder = val.isEmpty ? 'EXPLORER USER' : val.toUpperCase()),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Card Number',
                      labelStyle: const TextStyle(color: AppColors.textMuted),
                      filled: true,
                      fillColor: AppColors.cardObsidian,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                    onChanged: (val) => setState(() => _cardNumber = val.isEmpty ? '•••• •••• •••• 4242' : val),
                  ),
                ],

                // SECTION 2: UPI PAYMENT VIEW
                if (_selectedPaymentMethod == 1) ...[
                  const Text('Select UPI App', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      _buildUPIAppOption(0, 'Google Pay', Icons.account_balance_wallet, Colors.blue),
                      const SizedBox(width: 10),
                      _buildUPIAppOption(1, 'PhonePe', Icons.mobile_friendly, Colors.purpleAccent),
                      const SizedBox(width: 10),
                      _buildUPIAppOption(2, 'Paytm', Icons.payment, Colors.cyan),
                    ],
                  ),

                  const SizedBox(height: 24),
                  const Text('Or Enter Virtual Payment Address (UPI ID)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 14),

                  TextFormField(
                    controller: _upiIdController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'UPI ID (VPA)',
                      hintText: 'username@upi',
                      hintStyle: const TextStyle(color: AppColors.textMuted),
                      labelStyle: const TextStyle(color: AppColors.textMuted),
                      prefixIcon: const Icon(Icons.alternate_email, color: AppColors.lightPurpleAccent),
                      filled: true,
                      fillColor: AppColors.cardObsidian,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardObsidian,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_user, color: AppColors.success, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Instant UPI Verification Enabled. Secure auto-collect request will be sent to your UPI App.',
                            style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 30),

                // Pay Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: state.isBookingLoading
                        ? null
                        : () async {
                            final success = await state.checkout();
                            if (success && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Payment Completed! Generating Digital Receipt...')),
                              );
                              final latestBooking = state.bookingHistory.first;
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(builder: (_) => DigitalTicketScreen(booking: latestBooking)),
                              );
                            }
                          },
                    child: state.isBookingLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text('PAY ₹${state.cartTotal.toStringAsFixed(2)} NOW', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUPIAppOption(int index, String name, IconData icon, Color color) {
    final isSelected = _selectedUPIApp == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedUPIApp = index;
            if (index == 0) _upiIdController.text = 'explorer@okaxis';
            if (index == 1) _upiIdController.text = 'explorer@ybl';
            if (index == 2) _upiIdController.text = 'explorer@paytm';
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.cardObsidian,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.lightPurpleAccent : AppColors.primaryPurple.withOpacity(0.15),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.3),
                      blurRadius: 10,
                    )
                  ]
                : [],
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? AppColors.lightPurpleAccent : color, size: 24),
              const SizedBox(height: 6),
              Text(
                name,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
