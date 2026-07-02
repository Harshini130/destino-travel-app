import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class BadgeItem {
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;

  BadgeItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
  });
}

class BadgesScreen extends StatelessWidget {
  BadgesScreen({super.key});

  final List<BadgeItem> badges = [
    BadgeItem(
      title: 'First Flight',
      description: 'Embarked on your first travel package booking.',
      icon: Icons.flight_takeoff,
      isUnlocked: true,
    ),
    BadgeItem(
      title: 'Asia Wanderer',
      description: 'Discovered historic sites in Japan or Indonesia.',
      icon: Icons.temple_buddhist,
      isUnlocked: true,
    ),
    BadgeItem(
      title: 'Guide Companion',
      description: 'Booked a private verified guide for a local excursion.',
      icon: Icons.handshake,
      isUnlocked: true,
    ),
    BadgeItem(
      title: 'Aqua Diver',
      description: 'Complete a diving slot at the Great Barrier Reef.',
      icon: Icons.scuba_diving,
      isUnlocked: false,
    ),
    BadgeItem(
      title: 'Alpine Climber',
      description: 'Reach the Jungfraujoch summit in the Swiss Alps.',
      icon: Icons.terrain,
      isUnlocked: false,
    ),
    BadgeItem(
      title: 'Desert Ranger',
      description: 'Stay overnight under the stars in Serengeti or Cairo.',
      icon: Icons.wb_sunny,
      isUnlocked: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Traveler Badges'),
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
        child: GridView.builder(
          padding: const EdgeInsets.all(20.0),
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: badges.length,
          itemBuilder: (context, index) {
            final badge = badges[index];

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardObsidian,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: badge.isUnlocked 
                      ? AppColors.lightPurpleAccent.withOpacity(0.4) 
                      : AppColors.primaryPurple.withOpacity(0.08),
                  width: badge.isUnlocked ? 1.5 : 1,
                ),
                boxShadow: badge.isUnlocked
                    ? [
                        BoxShadow(
                          color: AppColors.primaryPurple.withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: badge.isUnlocked 
                          ? AppColors.primaryPurple.withOpacity(0.2) 
                          : AppColors.obsidianBackground,
                      border: Border.all(
                        color: badge.isUnlocked 
                            ? AppColors.lightPurpleAccent 
                            : AppColors.textMuted.withOpacity(0.3),
                      ),
                    ),
                    child: Icon(
                      badge.icon,
                      color: badge.isUnlocked ? AppColors.lightPurpleAccent : AppColors.textMuted,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Title
                  Text(
                    badge.title,
                    style: TextStyle(
                      color: badge.isUnlocked ? Colors.white : AppColors.textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  // Description
                  Expanded(
                    child: Text(
                      badge.description,
                      style: TextStyle(
                        color: badge.isUnlocked ? AppColors.textSecondary : AppColors.textMuted,
                        fontSize: 11,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!badge.isUnlocked) ...[
                    const SizedBox(height: 4),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock, color: AppColors.textMuted, size: 12),
                        SizedBox(width: 4),
                        Text('LOCKED', style: TextStyle(color: AppColors.textMuted, fontSize: 9, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
