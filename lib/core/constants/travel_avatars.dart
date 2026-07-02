class TravelAvatarItem {
  final String id;
  final String name;
  final String imageUrl;

  const TravelAvatarItem({
    required this.id,
    required this.name,
    required this.imageUrl,
  });
}

class TravelAvatars {
  static const List<TravelAvatarItem> catalog = [
    TravelAvatarItem(
      id: 'boy_explorer',
      name: 'Boy Adventurer',
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
    ),
    TravelAvatarItem(
      id: 'girl_nomad',
      name: 'Girl Nomad',
      imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=300&q=80',
    ),
    TravelAvatarItem(
      id: 'neon_cosmos',
      name: 'Neon Cosmos',
      imageUrl: 'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=300&q=80',
    ),
    TravelAvatarItem(
      id: 'compass_guide',
      name: 'Compass Guide',
      imageUrl: 'https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1?auto=format&fit=crop&w=300&q=80',
    ),
    TravelAvatarItem(
      id: 'sky_balloonist',
      name: 'Sky Balloonist',
      imageUrl: 'https://images.unsplash.com/photo-1507608616759-54f48f0af0ee?auto=format&fit=crop&w=300&q=80',
    ),
    TravelAvatarItem(
      id: 'alpine_summit',
      name: 'Alpine Summit',
      imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=300&q=80',
    ),
  ];
}
