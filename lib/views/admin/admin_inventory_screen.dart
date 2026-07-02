import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../models/destination_model.dart';
import '../../core/constants/colors.dart';

class AdminInventoryScreen extends StatelessWidget {
  const AdminInventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final destinations = state.filteredDestinations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory & Rate Management'),
        backgroundColor: AppColors.obsidianBackground,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          physics: const BouncingScrollPhysics(),
          itemCount: destinations.length,
          itemBuilder: (context, idx) {
            final dest = destinations[idx];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardObsidian,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(dest.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(dest.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 2),
                        Text(dest.continent, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        const SizedBox(height: 6),
                        Text('Base Package: ₹${dest.pricePerNight.toStringAsFixed(0)}/night', style: const TextStyle(color: AppColors.lightPurpleAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: AppColors.lightPurpleAccent, size: 20),
                    onPressed: () {
                      _showEditPackageDialog(context, state, dest);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showEditPackageDialog(BuildContext context, AppStateProvider state, DestinationModel dest) {
    final nameController = TextEditingController(text: dest.name);
    final locationController = TextEditingController(text: dest.location);
    final priceController = TextEditingController(text: dest.pricePerNight.toStringAsFixed(0));
    final ratingController = TextEditingController(text: dest.rating.toString());

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.cardObsidian,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Edit Package: ${dest.name}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Package Name', labelStyle: TextStyle(color: AppColors.textMuted)),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: locationController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Location / Territory', labelStyle: TextStyle(color: AppColors.textMuted)),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Price Per Night (₹)', labelStyle: TextStyle(color: AppColors.textMuted)),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: ratingController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Rating (0.0 - 5.0)', labelStyle: TextStyle(color: AppColors.textMuted)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPurple),
              onPressed: () {
                final newPrice = double.tryParse(priceController.text) ?? dest.pricePerNight;
                final newRating = double.tryParse(ratingController.text) ?? dest.rating;

                final updated = dest.copyWith(
                  name: nameController.text.trim().isEmpty ? dest.name : nameController.text.trim(),
                  location: locationController.text.trim().isEmpty ? dest.location : locationController.text.trim(),
                  pricePerNight: newPrice,
                  rating: newRating,
                );

                state.updateDestinationPackage(updated);
                Navigator.of(ctx).pop();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.success,
                    content: Text('Package "${updated.name}" updated successfully! Reflected across Client Hub.'),
                  ),
                );
              },
              child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }
}
