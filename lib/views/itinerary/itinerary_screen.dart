import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import '../../controllers/ai_controller.dart';
import '../../core/utils/shared_prefs_helper.dart';

class ItineraryItem {
  final String id;
  final String dayTitle;
  final String title;
  final String subtitle;
  final String time;

  ItineraryItem({
    required this.id,
    required this.dayTitle,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'dayTitle': dayTitle,
    'title': title,
    'subtitle': subtitle,
    'time': time,
  };

  factory ItineraryItem.fromMap(Map<String, dynamic> map) => ItineraryItem(
    id: map['id'] ?? '',
    dayTitle: map['dayTitle'] ?? 'Day 1',
    title: map['title'] ?? '',
    subtitle: map['subtitle'] ?? '',
    time: map['time'] ?? '12:00 PM',
  );
}

class ItineraryScreen extends StatefulWidget {
  const ItineraryScreen({super.key});

  @override
  State<ItineraryScreen> createState() => _ItineraryScreenState();
}

class _ItineraryScreenState extends State<ItineraryScreen> {
  final AIController _aiController = AIController();
  int _selectedDayIndex = 0;

  late List<ItineraryItem> _itineraryItems;

  @override
  void initState() {
    super.initState();
    _loadItineraryItems();
  }

  void _loadItineraryItems() {
    final state = Provider.of<AppStateProvider>(context, listen: false);
    final email = state.currentUser?.email ?? SharedPrefsHelper.getEmail();
    final stored = SharedPrefsHelper.getAccountItinerary(email);

    if (stored.isNotEmpty) {
      _itineraryItems = stored.map((m) => ItineraryItem.fromMap(m)).toList();
    } else {
      _itineraryItems = [
        ItineraryItem(id: '1', dayTitle: 'Day 1', title: 'Arrival & Luxury Check-In', subtitle: 'Private airport transfer & obsidian resort orientation', time: '02:00 PM'),
        ItineraryItem(id: '2', dayTitle: 'Day 1', title: 'Sunset Welcome Dinner', subtitle: '4-course gourmet dining at skyline lounge', time: '07:30 PM'),
        ItineraryItem(id: '3', dayTitle: 'Day 2', title: 'Guided Heritage Exploration', subtitle: 'Private tour of ancient shrines and historic architecture', time: '09:30 AM'),
        ItineraryItem(id: '4', dayTitle: 'Day 2', title: 'Local Craft Workshop', subtitle: 'Handmade souvenir artisan class with local masters', time: '03:00 PM'),
        ItineraryItem(id: '5', dayTitle: 'Day 3', title: 'Regional Gastronomy Tasting', subtitle: 'Sampling street food delicacies & high tea', time: '11:00 AM'),
        ItineraryItem(id: '6', dayTitle: 'Day 3', title: 'Evening River Cruise', subtitle: 'Relaxing voyage with live traditional acoustic performance', time: '06:00 PM'),
      ];
    }
  }

  void _saveCurrentItinerary() {
    final state = Provider.of<AppStateProvider>(context, listen: false);
    final email = state.currentUser?.email ?? SharedPrefsHelper.getEmail();
    final list = _itineraryItems.map((item) => item.toMap()).toList();
    SharedPrefsHelper.saveAccountItinerary(email, list);
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);
    final dest = state.selectedDestination;
    final destName = dest?.name ?? 'Kyoto';
    final weather = _aiController.getDestinationWeather(destName);

    final currentDayTitle = 'Day ${_selectedDayIndex + 1}';
    final dayItems = _itineraryItems.where((item) => item.dayTitle == currentDayTitle).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('$destName Timeline'),
        backgroundColor: AppColors.obsidianBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardObsidian,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primaryPurple.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPurple.withOpacity(0.2),
                    blurRadius: 12,
                  )
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryPurple.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.wb_sunny_outlined, color: AppColors.lightPurpleAccent, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Weather in $destName: ${weather['temp']} (${weather['condition']})', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        const SizedBox(height: 4),
                        const Text('Recommended Foods: Butter Chicken, Samosa Chaat & Biryani', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: 44,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, idx) {
                  final isSelected = _selectedDayIndex == idx;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDayIndex = idx),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryPurple : AppColors.cardObsidian,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: isSelected ? AppColors.lightPurpleAccent : Colors.transparent),
                      ),
                      child: Text(
                        'Day ${idx + 1}',
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                physics: const BouncingScrollPhysics(),
                itemCount: dayItems.length,
                itemBuilder: (context, idx) {
                  final item = dayItems[idx];
                  final isLast = idx == dayItems.length - 1;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.lightPurpleAccent,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryPurple.withOpacity(0.8),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                          ),
                          if (!isLast)
                            Container(
                              width: 2,
                              height: 70,
                              color: AppColors.primaryPurple.withOpacity(0.4),
                            ),
                        ],
                      ),
                      const SizedBox(width: 16),

                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.cardObsidian,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.primaryPurple.withOpacity(0.15)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(item.time, style: const TextStyle(color: AppColors.lightPurpleAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                                  const Icon(Icons.schedule, color: AppColors.textMuted, size: 14),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(item.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(item.subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryPurple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Custom Activity', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () => _showAddActivityBottomSheet(context),
      ),
    );
  }

  void _showAddActivityBottomSheet(BuildContext context) {
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final timeController = TextEditingController(text: '04:30 PM');

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardObsidian,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add Activity to Day ${_selectedDayIndex + 1}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: titleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Activity Title',
                      labelStyle: const TextStyle(color: AppColors.textMuted),
                      filled: true,
                      fillColor: AppColors.obsidianBackground,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: subtitleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Description / Notes',
                      labelStyle: const TextStyle(color: AppColors.textMuted),
                      filled: true,
                      fillColor: AppColors.obsidianBackground,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (picked != null) {
                        final formattedTime = picked.format(context);
                        setModalState(() {
                          timeController.text = formattedTime;
                        });
                      }
                    },
                    child: AbsorbPointer(
                      child: TextField(
                        controller: timeController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: 'Activity Schedule Time',
                          labelStyle: const TextStyle(color: AppColors.textMuted),
                          suffixIcon: const Icon(Icons.access_time, color: AppColors.lightPurpleAccent),
                          filled: true,
                          fillColor: AppColors.obsidianBackground,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPurple, padding: const EdgeInsets.symmetric(vertical: 14)),
                      onPressed: () {
                        if (titleController.text.trim().isNotEmpty) {
                          setState(() {
                            _itineraryItems.add(ItineraryItem(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              dayTitle: 'Day ${_selectedDayIndex + 1}',
                              title: titleController.text.trim(),
                              subtitle: subtitleController.text.trim().isEmpty ? 'Custom scheduled slot' : subtitleController.text.trim(),
                              time: timeController.text,
                            ));
                            _saveCurrentItinerary();
                          });
                        }
                        Navigator.of(ctx).pop();
                      },
                      child: const Text('Add to Timeline', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
