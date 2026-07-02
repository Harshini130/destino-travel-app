import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../models/booking_model.dart';
import '../../core/constants/colors.dart';

class AdminBookingsScreen extends StatefulWidget {
  const AdminBookingsScreen({super.key});

  @override
  State<AdminBookingsScreen> createState() => _AdminBookingsScreenState();
}

class _AdminBookingsScreenState extends State<AdminBookingsScreen> {
  String _selectedFilter = 'all'; // 'all', 'pending', 'approved', 'rejected'

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final allBookings = state.globalAdminBookings;

    final filtered = allBookings.where((b) {
      if (_selectedFilter == 'all') return true;
      if (_selectedFilter == 'pending') return b.status == 'pending';
      if (_selectedFilter == 'approved') return b.status == 'approved' || b.status == 'confirmed' || b.status == 'completed';
      if (_selectedFilter == 'rejected') return b.status == 'rejected';
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reservation Manager'),
        backgroundColor: AppColors.obsidianBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Column(
          children: [
            // Filter Selector Chips
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              color: AppColors.cardObsidian.withOpacity(0.5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFilterChip('All (${allBookings.length})', 'all'),
                  _buildFilterChip('Pending (${allBookings.where((b) => b.status == 'pending').length})', 'pending'),
                  _buildFilterChip('Approved', 'approved'),
                  _buildFilterChip('Rejected', 'rejected'),
                ],
              ),
            ),

            // Bookings List Stream/List
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inbox_outlined, size: 54, color: AppColors.textMuted.withOpacity(0.5)),
                          const SizedBox(height: 12),
                          Text(
                            'No $_selectedFilter requests found.',
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      physics: const BouncingScrollPhysics(),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final booking = filtered[index];
                        return _buildAdminBookingCard(context, state, booking);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedFilter == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryPurple : AppColors.obsidianBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.lightPurpleAccent : AppColors.primaryPurple.withOpacity(0.2),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildAdminBookingCard(BuildContext context, AppStateProvider state, BookingModel booking) {
    final dest = booking.destination;

    Color statusColor = Colors.amber;
    if (booking.status == 'approved' || booking.status == 'confirmed' || booking.status == 'completed') {
      statusColor = AppColors.success;
    } else if (booking.status == 'rejected') {
      statusColor = AppColors.errorCrimson;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardObsidian,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primaryPurple,
                      child: Icon(Icons.person, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Client Reservation',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: statusColor.withOpacity(0.4)),
                    ),
                    child: Text(
                      booking.status.toUpperCase(),
                      style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: AppColors.glassWhite, height: 1),
          const SizedBox(height: 14),

          // Details Matrix
          Text(
            dest.name,
            style: const TextStyle(color: AppColors.lightPurpleAccent, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            dest.location,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),

          if (booking.hotel != null) ...[
            Row(
              children: [
                const Icon(Icons.hotel, color: AppColors.textMuted, size: 14),
                const SizedBox(width: 6),
                Text('Lodging: ${booking.hotel!.name}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
              ],
            ),
            const SizedBox(height: 6),
          ],

          if (booking.guide != null) ...[
            Row(
              children: [
                const Icon(Icons.record_voice_over, color: AppColors.textMuted, size: 14),
                const SizedBox(width: 6),
                Text('Verified Guide: ${booking.guide!.name}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
              ],
            ),
            const SizedBox(height: 6),
          ],

          Row(
            children: [
              const Icon(Icons.calendar_today, color: AppColors.textMuted, size: 14),
              const SizedBox(width: 6),
              Text(
                'Dates: ${booking.startDate.day}/${booking.startDate.month}/${booking.startDate.year} - ${booking.endDate.day}/${booking.endDate.month}/${booking.endDate.year}',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
              ),
            ],
          ),

          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL BILL IN RUPEES', style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.bold)),
              Text(
                '₹${booking.totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          // Action callbacks if Pending
          if (booking.status == 'pending') ...[
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      state.approveBooking(booking.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Reservation for ${dest.name} Approved!')),
                      );
                    },
                    icon: const Icon(Icons.check_circle, size: 18, color: Colors.white),
                    label: const Text('APPROVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.errorCrimson,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      _showRejectionDialog(context, state, booking.id);
                    },
                    icon: const Icon(Icons.cancel, size: 18, color: Colors.white),
                    label: const Text('REJECT', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _showRejectionDialog(BuildContext context, AppStateProvider state, String bookingId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.cardObsidian,
          title: const Text('Reject Reservation', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Please state the reason for rejecting this travel request:', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'e.g. Hotel fully booked, Guide unavailable...',
                  hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                  filled: true,
                  fillColor: AppColors.obsidianBackground,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.errorCrimson),
              onPressed: () {
                final reason = controller.text.trim().isEmpty ? 'Slot unavailable' : controller.text.trim();
                state.rejectBooking(bookingId, reason);
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Reservation Rejected. Reason: $reason')),
                );
              },
              child: const Text('Confirm Reject', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}
