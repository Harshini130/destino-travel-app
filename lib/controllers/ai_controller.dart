import 'dart:math';

class AIChatMessage {
  final String sender; // 'user' or 'ai'
  final String text;
  final DateTime timestamp;

  AIChatMessage({
    required this.sender,
    required this.text,
    required this.timestamp,
  });
}

class AIController {
  // Generate random weather statistics for a destination
  Map<String, String> getDestinationWeather(String destinationName) {
    final random = Random(destinationName.hashCode);
    final temp = 18 + random.nextInt(15); // 18°C to 33°C
    final conditionIndex = random.nextInt(4);
    final conditions = ['Sunny & Clear', 'Partly Cloudy', 'Mist & Light Rain', 'Warm Tropical breeze'];
    final humidity = 50 + random.nextInt(40); // 50% to 90%
    final wind = 5 + random.nextInt(20); // 5 to 25 km/h
    
    return {
      'temp': '$temp°C',
      'condition': conditions[conditionIndex],
      'humidity': '$humidity%',
      'wind': '$wind km/h',
    };
  }

  // Get customized "hidden gems" based on destination id
  List<Map<String, String>> getHiddenGems(String destinationId) {
    switch (destinationId) {
      case 'kyoto_japan':
        return [
          {'name': 'Gio-ji Temple', 'description': 'A tiny, quiet temple famous for its lush, moss-covered garden and brilliant maple leaves.'},
          {'name': 'Otagi Nenbutsu-ji', 'description': 'Tucked away in the hills, this temple features 1,200 stone statues, each with a unique facial expression.'},
        ];
      case 'bali_indonesia':
        return [
          {'name': 'Sidemen Valley', 'description': 'The old, untouched Bali. Towering green terraces, quiet streams, and Mount Agung towering in the distance.'},
          {'name': 'Peguyangan Waterfall', 'description': 'A steep, scenic blue staircase down a cliff face leading to a freshwater spring right on the ocean edge.'},
        ];
      case 'paris_france':
        return [
          {'name': 'La Petite Ceinture', 'description': 'An abandoned circular railway line overgrown with wild flowers and vibrant street art, hidden in the city.'},
          {'name': 'Musée de l\'Orangerie', 'description': 'Tucked at the edge of Tuileries, this museum houses Monet\'s giant, curved Water Lilies panels.'},
        ];
      case 'rome_italy':
        return [
          {'name': 'The Aventine Keyhole', 'description': 'A small brass keyhole in a quiet villa door that perfectly frames a view of Saint Peter\'s Dome.'},
          {'name': 'Quartiere Coppedè', 'description': 'A whimsical neighborhood of fairytale castles, floral arches, and bizarre chandeliers hanging over streets.'},
        ];
      default:
        return [
          {'name': 'Secret Viewpoint Ridge', 'description': 'A 20-minute uphill hike preferred by locals, offering a stunning 360-degree panorama of the entire valley.'},
          {'name': 'Local Artisan Market Alley', 'description': 'Only active on Friday evenings, this hidden marketplace sells hand-carved souvenirs and traditional food.'},
        ];
    }
  }

  // Dynamic AI answers generator
  Future<String> askAI(String destinationName, String userMessage) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    final lower = userMessage.toLowerCase();
    final weather = getDestinationWeather(destinationName);
    final gems = getHiddenGems(destinationName.toLowerCase().replaceAll(' ', '_'));

    if (lower.contains('weather') || lower.contains('rain') || lower.contains('temp')) {
      return "Current weather in $destinationName is ${weather['temp']} with ${weather['condition']}. Humidity is at ${weather['humidity']} and wind speed is ${weather['wind']}. It's a great day to explore!";
    }

    if (lower.contains('gem') || lower.contains('secret') || lower.contains('hidden') || lower.contains('spot')) {
      final gemList = gems.map((g) => "• *${g['name']}*: ${g['description']}").join('\n');
      return "Here are the secret, off-the-radar spots in $destinationName:\n\n$gemList";
    }

    if (lower.contains('food') || lower.contains('eat') || lower.contains('restaurant')) {
      return "Local gastronomy is a must! In $destinationName, check out the smaller, family-owned diners located at least two blocks away from the main streets. They offer authentic flavors at a fraction of tourist prices.";
    }

    return "Fascinating query! Exploring $destinationName is a unique experience. I highly recommend visiting the local historical spots early at 7:00 AM to avoid crowds and catch the best lighting. Feel free to ask me about current weather, local hidden gems, or culinary secrets!";
  }

  Future<String> generateResponse({required String userPrompt, required String destinationName}) {
    return askAI(destinationName, userPrompt);
  }
}
