import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import 'chat_screen.dart';

class GuideListScreen extends StatelessWidget {
  const GuideListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final guides = state.suggestedGuides;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Tour Guides'),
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
        child: guides.isEmpty
            ? const Center(
                child: Text(
                  'No local guides available at this destination.',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(20.0),
                itemCount: guides.length,
                itemBuilder: (context, index) {
                  final guide = guides[index];
                  final isSelected = state.selectedGuide?.id == guide.id;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardObsidian,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected 
                            ? AppColors.lightPurpleAccent 
                            : AppColors.primaryPurple.withOpacity(0.1),
                        width: isSelected ? 2 : 1,
                      ),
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
                        Row(
                          children: [
                            // Profile Avatar
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: NetworkImage(guide.avatarUrl),
                            ),
                            const SizedBox(width: 14),
                            // Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        guide.name,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (guide.verified) ...[
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.verified,
                                          color: AppColors.lightPurpleAccent,
                                          size: 16,
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Speaks: ${guide.languages}',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: AppColors.starRating, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        guide.rating.toString(),
                                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                      ),
                                      const Spacer(),
                                      Text(
                                        '\$${guide.pricePerDay.toStringAsFixed(0)} / day',
                                        style: const TextStyle(
                                          color: AppColors.lightPurpleAccent,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 12),
                        Text(
                          guide.bio,
                          style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.4),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Actions row
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isSelected 
                                      ? AppColors.primaryPurple 
                                      : AppColors.cardObsidian,
                                  side: BorderSide(
                                    color: AppColors.primaryPurple.withOpacity(isSelected ? 0.0 : 0.4),
                                    width: 1.5,
                                  ),
                                  elevation: isSelected ? 4 : 0,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                onPressed: () {
                                  state.selectGuide(isSelected ? null : guide);
                                },
                                child: Text(
                                  isSelected ? 'Selected' : 'Book Guide',
                                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryPurple.withOpacity(0.15),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(color: AppColors.primaryPurple.withOpacity(0.3)),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => ChatScreen(guideId: guide.id, guideName: guide.name),
                                  ),
                                );
                              },
                              child: const Row(
                                children: [
                                  Icon(Icons.message_outlined, color: AppColors.lightPurpleAccent, size: 18),
                                  SizedBox(width: 6),
                                  Text('Chat', style: TextStyle(color: AppColors.lightPurpleAccent, fontSize: 13, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
