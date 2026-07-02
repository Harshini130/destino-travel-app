import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import '../auth/login_screen.dart';
import 'edit_profile_screen.dart';
import 'ticket_screen.dart';
import 'badges_screen.dart';
import '../itinerary/itinerary_screen.dart';
import 'avatar_selector_dialog.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final user = state.currentUser;
    final bookings = state.bookingHistory;

    if (user == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final avatar = user.avatarUrl.isNotEmpty
        ? user.avatarUrl
        : 'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=300&q=80';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Client Profile Matrix'),
        backgroundColor: AppColors.obsidianBackground,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.errorCrimson),
            onPressed: () async {
              await state.signOut();
              if (context.mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 800;
            final contentWidth = isDesktop ? 750.0 : constraints.maxWidth;

            return Center(
              child: SizedBox(
                width: contentWidth,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Vector Avatar & Name/Email Editor Container
                      Center(
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.lightPurpleAccent, width: 2),
                                    boxShadow: [BoxShadow(color: AppColors.primaryPurple.withOpacity(0.4), blurRadius: 15)],
                                  ),
                                  child: CircleAvatar(
                                    radius: 46,
                                    backgroundImage: NetworkImage(avatar),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => AvatarSelectorDialog(
                                        currentAvatarUrl: avatar,
                                        onAvatarSelected: (selectedUrl) {
                                          state.updateProfile(user.name, selectedUrl, user.bio);
                                        },
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: AppColors.primaryPurple,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(user.email, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: AppColors.lightPurpleAccent),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditProfileScreen()));
                                  },
                                  icon: const Icon(Icons.edit, size: 14, color: AppColors.lightPurpleAccent),
                                  label: const Text('Edit Details', style: TextStyle(color: AppColors.lightPurpleAccent, fontSize: 12)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Itinerary Shortcut Button
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ItineraryScreen()));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.cardObsidian,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.primaryPurple.withOpacity(0.3)),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.view_timeline, color: AppColors.lightPurpleAccent, size: 24),
                              SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('View Day-by-Day Itinerary Timeline', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                                    SizedBox(height: 2),
                                    Text('Custom activity slots & live weather', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 14),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Traveler Quick Stats Grid (Fully Responsive & Interactive)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildMiniStat('Visited', '12', Icons.public),
                          _buildMiniStat(
                            'Badges', '8', Icons.workspace_premium,
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (_) => BadgesScreen()));
                            },
                          ),
                          _buildMiniStat(
                            'Reviews', '18', Icons.rate_review,
                            onTap: () {
                              _showReviewsDialog(context);
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Live Ticket Approval Board Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Row(
                              children: [
                                Icon(Icons.airplane_ticket, color: AppColors.lightPurpleAccent, size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Live Ticket Approval Board',
                                    style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              state.populateMockHistory();
                            },
                            icon: const Icon(Icons.auto_fix_high, size: 14, color: AppColors.lightPurpleAccent),
                            label: const Text('Populate', style: TextStyle(color: AppColors.lightPurpleAccent, fontSize: 12)),
                          )
                        ],
                      ),
                      const SizedBox(height: 12),

                      bookings.isEmpty
                          ? Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.cardObsidian,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Center(
                                child: Text('No active reservations or tickets yet.', style: TextStyle(color: AppColors.textMuted)),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: bookings.length,
                              itemBuilder: (context, index) {
                                final b = bookings[index];
                                final isApproved = b.status == 'approved' || b.status == 'Approved' || b.status == 'confirmed' || b.status == 'completed';
                                final isPending = b.status == 'Paid & Pending Approval' || b.status == 'pending';

                                Color statusColor = AppColors.errorCrimson;
                                String statusText = b.status.toUpperCase();

                                if (isApproved) {
                                  statusColor = AppColors.success;
                                  statusText = 'CONFIRMED & APPROVED';
                                } else if (isPending) {
                                  statusColor = Colors.amber;
                                  statusText = 'PENDING APPROVAL';
                                }

                                return InkWell(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(builder: (_) => DigitalTicketScreen(booking: b)),
                                    );
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: AppColors.cardObsidian,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isApproved ? AppColors.success.withOpacity(0.5) : (isPending ? Colors.amber.withOpacity(0.5) : AppColors.primaryPurple.withOpacity(0.2)),
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(b.destination.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                                              const SizedBox(height: 4),
                                              Text('${b.destination.location}\n${b.startDate.day}/${b.startDate.month} to ${b.endDate.day}/${b.endDate.month}', style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: statusColor.withOpacity(0.2),
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: statusColor, width: 1),
                                                ),
                                                child: Text(statusText, style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.bold)),
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text('₹${b.totalAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value, IconData icon, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.cardObsidian,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.lightPurpleAccent, size: 20),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }

  void _showReviewsDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardObsidian,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.rate_review, color: AppColors.lightPurpleAccent, size: 24),
                  SizedBox(width: 10),
                  Text('My Verified Reviews', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              _buildReviewItem('Kyoto Sanctuary Tour', '⭐⭐⭐⭐⭐', 'Unbelievable private guide experience and skyline hotel!'),
              const SizedBox(height: 12),
              _buildReviewItem('Rome Colosseum VIP Access', '⭐⭐⭐⭐⭐', 'Flawless arrangements by Destino concierge.'),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPurple, padding: const EdgeInsets.symmetric(vertical: 12)),
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Close', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReviewItem(String title, String rating, String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.obsidianBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              Text(rating, style: const TextStyle(fontSize: 10)),
            ],
          ),
          const SizedBox(height: 4),
          Text(text, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
        ],
      ),
    );
  }
}
