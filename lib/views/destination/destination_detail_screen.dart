import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../models/hotel_model.dart';
import '../../core/constants/colors.dart';
import '../guide/guide_list_screen.dart';
import '../payment/billing_screen.dart';
import 'cuisine_screen.dart';

class DestinationDetailScreen extends StatelessWidget {
  const DestinationDetailScreen({super.key});

  IconData _getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi': return Icons.wifi;
      case 'pool': return Icons.pool;
      case 'spa': return Icons.spa;
      case 'gym': return Icons.fitness_center;
      case 'bar': return Icons.local_bar;
      case 'beach access': return Icons.beach_access;
      default: return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final destination = state.selectedDestination;

    if (destination == null) {
      return const Scaffold(body: Center(child: Text('No destination selected.')));
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Hero Header
                SliverAppBar(
                  expandedHeight: 320.0,
                  pinned: true,
                  backgroundColor: AppColors.obsidianBackground,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(destination.imageUrl, fit: BoxFit.cover),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Content details
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(destination.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 4),
                        Text(destination.location, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                        const SizedBox(height: 20),
                        const Text('About Destination', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 8),
                        Text(destination.details, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5)),
                        
                        const SizedBox(height: 24),
                        
                        // Regional Gastronomy Showcase Section
                        if (destination.localCuisine.isNotEmpty) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Local Must-Try Cuisine', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => CuisineGuideScreen(destinationName: destination.name)),
                                  );
                                },
                                child: const Text('View All', style: TextStyle(color: AppColors.lightPurpleAccent, fontSize: 12)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 140,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: destination.localCuisine.length,
                              itemBuilder: (context, idx) {
                                final dish = destination.localCuisine[idx];
                                return Container(
                                  width: 220,
                                  margin: const EdgeInsets.only(right: 14),
                                  decoration: BoxDecoration(
                                    color: AppColors.cardObsidian,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                                        child: Image.network(dish.imageUrl, width: 85, height: double.infinity, fit: BoxFit.cover),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(dish.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                                              const SizedBox(height: 4),
                                              Text(dish.tag, style: const TextStyle(color: AppColors.lightPurpleAccent, fontSize: 10), maxLines: 1),
                                              const SizedBox(height: 4),
                                              Text(dish.description, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],

                        // Hotel selection wrapped in Material widget
                        const Text('Recommended Lodging', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 12),
                        ...state.suggestedHotels.map((hotel) {
                          final isSelected = state.selectedHotel?.id == hotel.id;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: AppColors.cardObsidian,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: isSelected ? AppColors.lightPurpleAccent : AppColors.primaryPurple.withOpacity(0.15)),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                              child: ListTile(
                                leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(hotel.imageUrl, width: 60, height: 60, fit: BoxFit.cover)),
                                title: Text(hotel.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                                subtitle: Text('₹${hotel.pricePerNight.toStringAsFixed(0)}/night • ${hotel.rating} ★', style: const TextStyle(color: AppColors.lightPurpleAccent, fontSize: 12)),
                                trailing: Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.lightPurpleAccent : AppColors.textMuted),
                                onTap: () => state.selectHotel(isSelected ? null : hotel),
                              ),
                            ),
                          );
                        }),

                        const SizedBox(height: 20),
                        
                        // Guide selection trigger
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.cardObsidian,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Personal Tour Guide',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      state.selectedGuide != null ? state.selectedGuide!.name : 'Enhance your trip with a local expert',
                                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryPurple,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                ),
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GuideListScreen()));
                                },
                                child: Text(state.selectedGuide != null ? 'Change' : 'Select Guide', style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Bottom Sticky Checkout Bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardObsidian,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Package Rate', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text('₹${destination.pricePerNight.toStringAsFixed(0)}/night', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryPurple,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BillingScreen()));
                      },
                      child: const Text('PROCEED TO BOOK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
