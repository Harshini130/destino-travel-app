import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class LocalDish {
  final String name;
  final String imageUrl;
  final String tag;
  final String description;
  final String recommendedPlace;

  LocalDish({
    required this.name,
    required this.imageUrl,
    required this.tag,
    required this.description,
    required this.recommendedPlace,
  });
}

class CuisineGuideScreen extends StatelessWidget {
  final String destinationName;

  const CuisineGuideScreen({super.key, required this.destinationName});

  List<LocalDish> _getDishes(String name) {
    // Return authentic dishes based on destination
    final cleanName = name.toLowerCase();
    if (cleanName.contains('kyoto')) {
      return [
        LocalDish(
          name: 'Kaiseki Ryori',
          imageUrl: 'https://images.unsplash.com/photo-1611143669185-af224c5e3252?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Multi-course',
          description: 'Traditional multi-course Japanese dinner. A fine art balancing the taste, texture, and seasonal color of foods.',
          recommendedPlace: 'Gion Karyo Restaurant, Kyoto',
        ),
        LocalDish(
          name: 'Matcha Uji Parfait',
          imageUrl: 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?auto=format&fit=crop&w=500&q=80',
          tag: 'Sweet • Dessert',
          description: 'Premium stone-ground green tea layered with sweet red bean paste, mochi balls, and matcha whipped cream.',
          recommendedPlace: 'Tsujiri Tea House, Uji',
        ),
      ];
    } else if (cleanName.contains('bali')) {
      return [
        LocalDish(
          name: 'Nasi Goreng Kampur',
          imageUrl: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Fried Rice',
          description: 'Indonesian fried rice seasoned with sweet soy sauce, garlic, shallot, tamarind, and chili, served with a sunny-side-up egg and chicken satay.',
          recommendedPlace: 'Warung Naughty Nuri, Ubud',
        ),
        LocalDish(
          name: 'Sate Lilit',
          imageUrl: 'https://images.unsplash.com/photo-1529042410759-befb1204b468?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Grilled skewers',
          description: 'Minced fish or pork combined with grated coconut, coconut milk, lemon juice, shallots, and chili, wrapped around lemongrass sticks.',
          recommendedPlace: 'Sate Lilit Warung, Seminyak',
        ),
      ];
    } else {
      // Default placeholder dishes
      return [
        LocalDish(
          name: 'Traditional Platter',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Local Classic',
          description: 'A curated collection of locally sourced herbs, slow-cooked meats, and signature flatbreads representing centuries of heritage.',
          recommendedPlace: 'Heritage Plaza Diner, City Center',
        ),
        LocalDish(
          name: 'Signature Artisan Beverage',
          imageUrl: 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=500&q=80',
          tag: 'Sweet • Hot/Cold',
          description: 'Locally grown beans roasted over wood fires, spiced with cinnamon and served with sweetened local milk.',
          recommendedPlace: 'The Alchemist Coffee Club',
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final dishes = _getDishes(destinationName);

    return Scaffold(
      appBar: AppBar(
        title: Text('$destinationName Local Food'),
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
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          itemCount: dishes.length,
          itemBuilder: (context, index) {
            final dish = dishes[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: AppColors.cardObsidian,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primaryPurple.withOpacity(0.15), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                    child: Image.network(
                      dish.imageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryPurple.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            dish.tag,
                            style: const TextStyle(
                              color: AppColors.lightPurpleAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          dish.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          dish.description,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Icon(Icons.restaurant, color: AppColors.lightPurpleAccent, size: 14),
                            const SizedBox(width: 6),
                            const Text('Best Tried At: ', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                            Expanded(
                              child: Text(
                                dish.recommendedPlace,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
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
