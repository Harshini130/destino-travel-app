import '../models/destination_model.dart';
import '../models/hotel_model.dart';
import '../models/guide_model.dart';
import '../core/constants/assets.dart';

class ExploreController {
  // Master list of all destinations (5 per continent) with embedded Rupee pricing & LocalCuisine
  final List<DestinationModel> _destinations = [
    // === ASIA ===
    DestinationModel(
      id: 'kyoto_japan',
      name: 'Kyoto',
      continent: 'Asia',
      imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80',
      description: 'Step into a world of ancient shrines, sublime gardens, and traditional teahouses. Kyoto represents the historic soul of Japan.',
      rating: 4.9,
      pricePerNight: 9500.0,
      location: 'Honshu, Japan',
      details: 'Kyoto, once the capital of Japan, is famous for its thousands of classical Buddhist temples, gardens, imperial palaces, Shinto shrines, and traditional wooden houses. It is also known for formal traditions such as kaiseki dining and geisha entertainers.',
      activities: ['Bamboo Forest Walk', 'Tea Ceremony', 'Fushimi Inari Shrine Hike', 'Kinkaku-ji Temple Visit'],
      localCuisine: [
        CuisineModel(
          name: 'Kaiseki Ryori',
          imageUrl: 'https://images.unsplash.com/photo-1611143669185-af224c5e3252?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Multi-course',
          description: 'Traditional multi-course Japanese dinner. A fine art balancing taste, texture, and seasonal colors.',
          recommendedPlace: 'Gion Karyo Restaurant, Kyoto',
        ),
        CuisineModel(
          name: 'Matcha Uji Parfait',
          imageUrl: 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?auto=format&fit=crop&w=500&q=80',
          tag: 'Sweet • Dessert',
          description: 'Premium stone-ground green tea layered with sweet red bean paste and mochi balls.',
          recommendedPlace: 'Tsujiri Tea House, Uji',
        ),
      ],
    ),
    DestinationModel(
      id: 'bali_indonesia',
      name: 'Bali',
      continent: 'Asia',
      imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80',
      description: 'A tropical paradise famed for its forested volcanic mountains, iconic rice paddies, beaches, and coral reefs.',
      rating: 4.8,
      pricePerNight: 6800.0,
      location: 'Bali, Indonesia',
      details: 'Bali is a province of Indonesia and the westernmost of the Lesser Sunda Islands. East of Java and west of Lombok, the province includes the island of Bali and a few smaller neighbouring islands.',
      activities: ['Ubud Rice Terrace Tour', 'Scuba Diving in Tulamben', 'Tanah Lot Sunset Watch', 'Surfing at Uluwatu'],
      localCuisine: [
        CuisineModel(
          name: 'Nasi Goreng Kampur',
          imageUrl: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Fried Rice',
          description: 'Indonesian fried rice seasoned with sweet soy sauce, garlic, and chili, served with satay skewers.',
          recommendedPlace: 'Warung Naughty Nuri, Ubud',
        ),
        CuisineModel(
          name: 'Sate Lilit',
          imageUrl: 'https://images.unsplash.com/photo-1529042410759-befb1204b468?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Skewers',
          description: 'Minced fish or pork combined with grated coconut and lemon juice wrapped around lemongrass sticks.',
          recommendedPlace: 'Seminyak Satay Corner',
        ),
      ],
    ),
    DestinationModel(
      id: 'taj_mahal_india',
      name: 'Taj Mahal',
      continent: 'Asia',
      imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=800&q=80',
      description: 'An ivory-white marble mausoleum on the south bank of the Yamuna river, a universal symbol of eternal love.',
      rating: 4.9,
      pricePerNight: 7500.0,
      location: 'Agra, India',
      details: 'Commissioned in 1632 by the Mughal emperor Shah Jahan to house the tomb of his favourite wife, Mumtaz Mahal. The monument attracts millions of visitors annually.',
      activities: ['Sunrise Heritage Tour', 'Yamuna River Boat Ride', 'Agra Fort Exploration', 'Local Marble Crafting Walk'],
      localCuisine: [
        CuisineModel(
          name: 'Agra Petha',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Sweet • Heritage',
          description: 'A translucent soft candy made from ash gourd vegetables, flavored with saffron and rose water.',
          recommendedPlace: 'Panchi Petha Store, Agra',
        ),
        CuisineModel(
          name: 'Mughlai Bedai & Jalebi',
          imageUrl: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory & Sweet • Breakfast',
          description: 'Puffy deep-fried bread stuffed with spiced lentils, served with spicy potato curry and crispy jalebis.',
          recommendedPlace: 'Deviram Sweets, Sadar Bazaar',
        ),
      ],
    ),
    DestinationModel(
      id: 'phuket_thailand',
      name: 'Phuket',
      continent: 'Asia',
      imageUrl: 'https://images.unsplash.com/photo-1589308078059-be1415eab4c3?auto=format&fit=crop&w=800&q=80',
      description: 'Thailand\'s largest island, featuring golden sandy beaches, transparent waters, and neon-lit nightlife hubs.',
      rating: 4.7,
      pricePerNight: 5500.0,
      location: 'Phuket, Thailand',
      details: 'Phuket is a rainforested, mountainous island in the Andaman Sea. It has some of Thailand’s most popular beaches situated along clear waters.',
      activities: ['Phi Phi Islands Speedboat Tour', 'Big Buddha Viewpoint Hike', 'Old Phuket Town Walk', 'Patong Beach Water Sports'],
      localCuisine: [
        CuisineModel(
          name: 'Tom Yum Goong',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Seafood Soup',
          description: 'A fragrant lemongrass and galangal hot soup packed with giant tiger prawns and fresh mushrooms.',
          recommendedPlace: 'Raya Restaurant, Phuket Town',
        ),
      ],
    ),
    DestinationModel(
      id: 'halong_bay_vietnam',
      name: 'Ha Long Bay',
      continent: 'Asia',
      imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80',
      description: 'Thousands of towering limestone islands topped by rainforests emerge dramatically from emerald green waters.',
      rating: 4.8,
      pricePerNight: 8800.0,
      location: 'Quang Ninh, Vietnam',
      details: 'Ha Long Bay is a UNESCO World Heritage Site featuring thousands of limestone karsts and isles created over millions of years.',
      activities: ['Overnight Cruise Voyage', 'Kayaking Through Caves', 'Sung Sot Cave Trekking', 'Floating Village Visit'],
      localCuisine: [
        CuisineModel(
          name: 'Cha Ca La Vong',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Grilled Fish',
          description: 'Turmeric-marinated grilled fish served with dill, spring onions, rice noodles, and roasted peanuts.',
          recommendedPlace: 'Ha Long Night Market',
        ),
      ],
    ),

    // === EUROPE ===
    DestinationModel(
      id: 'paris_france',
      name: 'Paris',
      continent: 'Europe',
      imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80',
      description: 'The global center for art, fashion, gastronomy, and culture. A romantic labyrinth of cobblestone and lights.',
      rating: 4.9,
      pricePerNight: 14500.0,
      location: 'Île-de-France, France',
      details: 'Paris, France\'s capital, is a major European city and a global center for art, fashion, gastronomy and culture.',
      activities: ['Eiffel Tower Summit Access', 'Louvre Museum Tour', 'Seine River Cruise Dinner', 'Montmartre Artists Walk'],
      localCuisine: [
        CuisineModel(
          name: 'Classic Butter Croissant & Cafe',
          imageUrl: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=500&q=80',
          tag: 'Bakery • Breakfast',
          description: 'Flaky, buttery pastries freshly baked every dawn, paired with dark espresso.',
          recommendedPlace: 'Du Pain et des Idées, Paris',
        ),
      ],
    ),
    DestinationModel(
      id: 'santorini_greece',
      name: 'Santorini',
      continent: 'Europe',
      imageUrl: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80',
      description: 'Breathtaking volcanic views, iconic blue-domed white houses, and some of the world\'s most famous sunsets.',
      rating: 4.9,
      pricePerNight: 16200.0,
      location: 'Cyclades, Greece',
      details: 'Santorini is one of the Cyclades islands in the Aegean Sea. The whitewashed, cubiform houses cling to cliffs above an underwater caldera.',
      activities: ['Oia Sunset Photography', 'Volcano Caldera Sailing', 'Akrotiri Archaeological Tour', 'Wine Tasting Cruise'],
      localCuisine: [
        CuisineModel(
          name: 'Greek Souvlaki & Fava',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Grill',
          description: 'Grilled skewers served with pita bread, tzatziki sauce, and local yellow split pea puree.',
          recommendedPlace: 'Lucky\'s Souvlakis, Fira',
        ),
      ],
    ),
    DestinationModel(
      id: 'rome_italy',
      name: 'Rome',
      continent: 'Europe',
      imageUrl: 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=800&q=80',
      description: 'A vibrant cosmopolitan city with nearly 3,000 years of globally influential art, architecture, and history.',
      rating: 4.8,
      pricePerNight: 11800.0,
      location: 'Lazio, Italy',
      details: 'Rome is the capital city of Italy. Ancient ruins such as the Forum and the Colosseum evoke the power of the former Roman Empire.',
      activities: ['Colosseum & Forum Arena Tour', 'Vatican Museums & Chapel Walk', 'Trevi Fountain Coins Toss', 'Pasta Making Workshop'],
      localCuisine: [
        CuisineModel(
          name: 'Authentic Carbonara Pasta',
          imageUrl: 'https://images.unsplash.com/photo-1612874742237-6526221588e3?auto=format&fit=crop&w=500&q=80',
          tag: 'Rich • Pasta',
          description: 'Roman pasta tossed with guanciale cured pork, fresh egg yolks, Pecorino Romano cheese, and black pepper.',
          recommendedPlace: 'Trattoria da Enzo, Trastevere',
        ),
      ],
    ),
    DestinationModel(
      id: 'swiss_alps_switzerland',
      name: 'Swiss Alps',
      continent: 'Europe',
      imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
      description: 'Majestic snow-capped peaks, crystal clear alpine lakes, and quaint wooden mountain chalets.',
      rating: 4.9,
      pricePerNight: 19500.0,
      location: 'Interlaken, Switzerland',
      details: 'The Alpine region of Switzerland represents a major natural feature of the country.',
      activities: ['Jungfraujoch Train Voyage', 'Alpine Skiing Adventure', 'Lake Brienz Cruise ride', 'Paragliding over Interlaken'],
      localCuisine: [
        CuisineModel(
          name: 'Swiss Cheese Fondue',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Warm • Cheesy',
          description: 'Melted Gruyère and Emmental cheeses served in a communal pot for dipping crusty bread cubes.',
          recommendedPlace: 'Fondue Chalet, Interlaken',
        ),
      ],
    ),
    DestinationModel(
      id: 'barcelona_spain',
      name: 'Barcelona',
      continent: 'Europe',
      imageUrl: 'https://images.unsplash.com/photo-1539037116277-4db20889f2d4?auto=format&fit=crop&w=800&q=80',
      description: 'A sun-drenched seaside city showcasing bizarre Gaudí architecture, Gothic history, and delicious tapas.',
      rating: 4.8,
      pricePerNight: 11200.0,
      location: 'Catalonia, Spain',
      details: 'Barcelona is a city on the coast of northeastern Spain, famous for its architecture like the Sagrada Família.',
      activities: ['Sagrada Família Guided Tour', 'Park Güell Wander', 'Gothic Quarter Walking Tour', 'Tapas & Sangria Evening'],
      localCuisine: [
        CuisineModel(
          name: 'Seafood Paella & Tapas',
          imageUrl: 'https://images.unsplash.com/photo-1534080564583-6be75777b70a?auto=format&fit=crop&w=500&q=80',
          tag: 'Savory • Rice',
          description: 'Saffron-infused rice cooked in a broad shallow pan with fresh Mediterranean prawns, mussels, and squid.',
          recommendedPlace: 'Can Majó, Barceloneta',
        ),
      ],
    ),

    // === AFRICA ===
    DestinationModel(
      id: 'serengeti_tanzania',
      name: 'Serengeti',
      continent: 'Africa',
      imageUrl: 'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?auto=format&fit=crop&w=800&q=80',
      description: 'Witness the epic Great Migration across vast golden savannah plains under a burning African sun.',
      rating: 4.9,
      pricePerNight: 22000.0,
      location: 'Serengeti National Park, Tanzania',
      details: 'The Serengeti National Park is famous for its annual migration of over 1.5 million wildebeest and zebra.',
      activities: ['Dawn Hot Air Balloon Safari', '4x4 Predator Search Drive', 'Maasai Village Cultural Visit', 'Campfire Bush Dinner'],
      localCuisine: [
        CuisineModel(
          name: 'Ugali & Nyama Choma',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Rustic • Grilled Meat',
          description: 'Stiff cornmeal porridge served alongside slow-roasted grilled goat meat and spicy kachumbari salad.',
          recommendedPlace: 'Serengeti Safari Lodge Bush Grill',
        ),
      ],
    ),
    DestinationModel(
      id: 'cairo_egypt',
      name: 'Cairo',
      continent: 'Africa',
      imageUrl: 'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&w=800&q=80',
      description: 'Stand in awe before the Great Pyramids of Giza, the oldest of the Seven Wonders of the Ancient World.',
      rating: 4.8,
      pricePerNight: 7800.0,
      location: 'Giza Plateau, Egypt',
      details: 'Cairo, Egypt’s sprawling capital, is home to the Egyptian Museum and nearby iconic Giza pyramids.',
      activities: ['Giza Pyramids Camel Trek', 'Grand Egyptian Museum Tour', 'Khan el-Khalili Bazaar Shopping', 'Nile River Felucca Sunset'],
      localCuisine: [
        CuisineModel(
          name: 'Koshary',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Carb-Loaded • Street Food',
          description: 'Egypt national dish blending rice, macaroni, and lentils topped with spiced tomato sauce and fried onions.',
          recommendedPlace: 'Koshary Abou Tarek, Cairo',
        ),
      ],
    ),
    DestinationModel(
      id: 'cape_town_south_africa',
      name: 'Cape Town',
      continent: 'Africa',
      imageUrl: 'https://images.unsplash.com/photo-1580618672591-eb180b1a973f?auto=format&fit=crop&w=800&q=80',
      description: 'A harbor city defined by the dramatic Table Mountain, wild penguin colonies, and rolling vineyards.',
      rating: 4.8,
      pricePerNight: 9800.0,
      location: 'Western Cape, South Africa',
      details: 'Cape Town is a port city on South Africa’s southwest coast beneath the imposing Table Mountain.',
      activities: ['Table Mountain Cableway Ride', 'Boulders Beach Penguins Tour', 'Robben Island Historic Cruise', 'Cape Point Scenic Tour'],
      localCuisine: [
        CuisineModel(
          name: 'Cape Malay Bobotie',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Spiced • Baked Curry',
          description: 'Spiced minced meat baked with a savory egg-based custard topping, served with yellow turmeric rice.',
          recommendedPlace: 'Bo-Kaap Kombuis, Cape Town',
        ),
      ],
    ),
    DestinationModel(
      id: 'marrakech_morocco',
      name: 'Marrakech',
      continent: 'Africa',
      imageUrl: 'https://images.unsplash.com/photo-1539650116574-8efeb43e2750?auto=format&fit=crop&w=800&q=80',
      description: 'Immerse your senses in a colorful maze of souks, spices, active squares, and palace gardens.',
      rating: 4.7,
      pricePerNight: 6900.0,
      location: 'Marrakesh-Safi, Morocco',
      details: 'Marrakesh is a former imperial city in western Morocco home to mosques, palaces and medieval walled medinas.',
      activities: ['Jemaa el-Fnaa Night Market Walk', 'Majorelle Garden Guided Visit', 'Bahia Palace Photo Session', 'Atlas Mountains Day Trek'],
      localCuisine: [
        CuisineModel(
          name: 'Slow-Cooked Lamb Tagine',
          imageUrl: 'https://images.unsplash.com/photo-1541518763669-27fef04b14da?auto=format&fit=crop&w=500&q=80',
          tag: 'Aromatic • Claypot Stew',
          description: 'Tender lamb stew cooked slowly in a conical clay pot with prunes, almonds, and warm Moroccan spices.',
          recommendedPlace: 'Le Jardin Medina, Marrakech',
        ),
      ],
    ),
    DestinationModel(
      id: 'victoria_falls_zimbabwe',
      name: 'Victoria Falls',
      continent: 'Africa',
      imageUrl: 'https://images.unsplash.com/photo-1603203040743-24ccd66064af?auto=format&fit=crop&w=800&q=80',
      description: 'One of the world\'s largest waterfalls, forming a thundering curtain of mist between two nations.',
      rating: 4.9,
      pricePerNight: 12500.0,
      location: 'Matabeleland North, Zimbabwe',
      details: 'Victoria Falls is located on the Zambezi River between Zambia and Zimbabwe.',
      activities: ['Helicopter "Flight of Angels"', 'Rainforest Canopy Walkway', 'Devil\'s Pool Swimming (Seasonal)', 'Zambezi River Sunset Cruise'],
      localCuisine: [
        CuisineModel(
          name: 'Zambezi Bream & Sadza',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Freshwater Fish',
          description: 'Pan-fried freshwater bream fish caught right from the river, paired with cornmeal sadza dough.',
          recommendedPlace: 'The Boma Restaurant, Victoria Falls',
        ),
      ],
    ),

    // === AMERICAS ===
    DestinationModel(
      id: 'new_york_city_usa',
      name: 'New York City',
      continent: 'Americas',
      imageUrl: 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?auto=format&fit=crop&w=800&q=80',
      description: 'The city that never sleeps, famous for Broadway, towering skyscrapers, and Central Park.',
      rating: 4.8,
      pricePerNight: 18000.0,
      location: 'New York, USA',
      details: 'New York City comprises 5 boroughs sitting where the Hudson River meets the Atlantic Ocean.',
      activities: ['Broadway Musical Ticket', 'Empire State Building Deck Visit', 'Central Park Bicycle Tour', 'Statue of Liberty Ferry'],
      localCuisine: [
        CuisineModel(
          name: 'New York Thin-Crust Pizza',
          imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=500&q=80',
          tag: 'Cheesy • Iconic Slice',
          description: 'Large, wide fold-in-half slices topped with tangy tomato marinara and gooey mozzarella.',
          recommendedPlace: 'Joe\'s Pizza, Greenwich Village',
        ),
      ],
    ),
    DestinationModel(
      id: 'machu_picchu_peru',
      name: 'Machu Picchu',
      continent: 'Americas',
      imageUrl: 'https://images.unsplash.com/photo-1587595431973-160d0d94add1?auto=format&fit=crop&w=800&q=80',
      description: 'An ancient Incan citadel set high in the Andes Mountains, shrouded in clouds and history.',
      rating: 4.9,
      pricePerNight: 8900.0,
      location: 'Cusco Region, Peru',
      details: 'Machu Picchu is an Incan citadel set high in the Andes Mountains in Peru, built in the 15th century.',
      activities: ['Classic Inca Trail Hike', 'Lost City Guided Archaeology Tour', 'Huayna Picchu Summit Climb', 'Aguas Calientes Thermal Baths'],
      localCuisine: [
        CuisineModel(
          name: 'Peruvian Ceviche',
          imageUrl: 'https://images.unsplash.com/photo-1535400255456-984241443b29?auto=format&fit=crop&w=500&q=80',
          tag: 'Citrus • Raw Seafood',
          description: 'Fresh sea bass cured in lime juice, spiced with rocoto chili, served with sweet potatoes and giant corn.',
          recommendedPlace: 'Cicciolina, Cusco',
        ),
      ],
    ),
    DestinationModel(
      id: 'rio_de_janeiro_brazil',
      name: 'Rio de Janeiro',
      continent: 'Americas',
      imageUrl: 'https://images.unsplash.com/photo-1483729558449-99ef09a8c325?auto=format&fit=crop&w=800&q=80',
      description: 'A festive coastal metropolis backed by dramatic mountains, Copa Cabana beach, and Christ the Redeemer.',
      rating: 4.8,
      pricePerNight: 8200.0,
      location: 'Rio de Janeiro, Brazil',
      details: 'Rio de Janeiro is famed for Copacabana beaches, Sugarloaf mountain, and Sambadrome parades.',
      activities: ['Corcovado & Christ the Redeemer Tour', 'Sugarloaf Mountain Cableway Ride', 'Copacabana Beach Volleyball & Sunbathe', 'Samba Dance Lesson'],
      localCuisine: [
        CuisineModel(
          name: 'Feijoada Completa',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Hearty • Black Bean Stew',
          description: 'A rich black bean stew simmered with salted beef and pork sausages, served with farofa toasted cassava.',
          recommendedPlace: 'Casa da Feijoada, Ipanema',
        ),
      ],
    ),
    DestinationModel(
      id: 'banff_canada',
      name: 'Banff',
      continent: 'Americas',
      imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
      description: 'Turquoise glacial lakes, massive pine forests, and towering Rocky Mountain peaks.',
      rating: 4.9,
      pricePerNight: 13800.0,
      location: 'Alberta, Canada',
      details: 'Banff National Park is Canada\'s oldest national park, established in 1885 in the Rocky Mountains.',
      activities: ['Lake Louise Kayaking', 'Banff Gondola Ride', 'Johnston Canyon Ice Walk (Seasonal)', 'Sulphur Mountain Hot Springs'],
      localCuisine: [
        CuisineModel(
          name: 'Canadian Poutine & Bison Burger',
          imageUrl: 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?auto=format&fit=crop&w=500&q=80',
          tag: 'Comfort Food',
          description: 'Crispy French fries smothered in rich brown gravy and squeaky cheese curds.',
          recommendedPlace: 'The Maple Leaf, Banff',
        ),
      ],
    ),
    DestinationModel(
      id: 'cancun_mexico',
      name: 'Cancun',
      continent: 'Americas',
      imageUrl: 'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?auto=format&fit=crop&w=800&q=80',
      description: 'Beautiful white sand beaches, crystalline turquoise waters, and ancient Mayan ruins nearby.',
      rating: 4.7,
      pricePerNight: 9400.0,
      location: 'Quintana Roo, Mexico',
      details: 'Cancún is known for its beaches, numerous resorts and proximity to Mayan ruins.',
      activities: ['Chichen Itza Mayan Ruins Day Tour', 'Cenote Snorkeling Adventure', 'Catamaran Sailing to Isla Mujeres', 'Coco Bongo Show Ticket'],
      localCuisine: [
        CuisineModel(
          name: 'Cochinita Pibil Tacos',
          imageUrl: 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=500&q=80',
          tag: 'Spicy • Slow Roasted',
          description: 'Yucatecan slow-roasted pork marinated in strongly acidic citrus juice and colored with annatto seed.',
          recommendedPlace: 'Taqueria Coapenitos, Cancun',
        ),
      ],
    ),

    // === OCEANIA ===
    DestinationModel(
      id: 'sydney_australia',
      name: 'Sydney',
      continent: 'Oceania',
      imageUrl: 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?auto=format&fit=crop&w=800&q=80',
      description: 'A vibrant harbor metropolis featuring the iconic Opera House, Harbour Bridge, and sandy surf beaches.',
      rating: 4.8,
      pricePerNight: 12800.0,
      location: 'New South Wales, Australia',
      details: 'Sydney is best known for its Sydney Opera House with a distinctive sail-like design.',
      activities: ['Sydney Opera House Behind-the-Scenes', 'Harbour Bridge Climb', 'Bondi to Coogee Beach Walk', 'Taronga Zoo Wildlife Ferry'],
      localCuisine: [
        CuisineModel(
          name: 'Sydney Rock Oysters & Pavlova',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Fresh • Seafood & Dessert',
          description: 'Freshly shucked rock oysters followed by crisp meringue topped with whipped cream and passionfruit.',
          recommendedPlace: 'Sydney Cove Seafood Grill',
        ),
      ],
    ),
    DestinationModel(
      id: 'queenstown_nz',
      name: 'Queenstown',
      continent: 'Oceania',
      imageUrl: 'https://images.unsplash.com/photo-1589871189143-a1410c611ff2?auto=format&fit=crop&w=800&q=80',
      description: 'The adventure capital of the world, nestled against Lake Wakatipu and the dramatic Remarkables.',
      rating: 4.9,
      pricePerNight: 11900.0,
      location: 'Otago, New Zealand',
      details: 'Queenstown is situated on the shores of Lake Wakatipu set against the dramatic Southern Alps.',
      activities: ['Bungy Jump from Kawarau Bridge', 'Shotover Jet Boat Ride', 'Skyline Gondola & Luge Track', 'Milford Sound Day Cruise'],
      localCuisine: [
        CuisineModel(
          name: 'Famous Fergburger & Kiwi Pie',
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=500&q=80',
          tag: 'Gourmet • Burger',
          description: 'Colossal prime New Zealand beef patty loaded with bacon, cheddar, pineapple, and beetroot.',
          recommendedPlace: 'Fergburger, Shotover Street',
        ),
      ],
    ),
    DestinationModel(
      id: 'bora_bora',
      name: 'Bora Bora',
      continent: 'Oceania',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80',
      description: 'An island of absolute luxury, renowned for its turquoise lagoons, coral reefs, and overwater bungalows.',
      rating: 4.9,
      pricePerNight: 28500.0,
      location: 'French Polynesia',
      details: 'Bora Bora is surrounded by sand-fringed motus and a turquoise lagoon protected by a coral reef.',
      activities: ['Overwater Bungalow Sunrise Breakfast', 'Shark & Ray Snorkeling Safari', 'Mount Otemanu 4x4 Tour', 'Jet Ski Island Lagoon Circle'],
      localCuisine: [
        CuisineModel(
          name: 'Poisson Cru',
          imageUrl: 'https://images.unsplash.com/photo-1535400255456-984241443b29?auto=format&fit=crop&w=500&q=80',
          tag: 'Tropical • Raw Fish Salad',
          description: 'Raw red tuna marinated in lime juice and tossed with fresh diced cucumber, tomatoes, and coconut milk.',
          recommendedPlace: 'Bloody Mary\'s Restaurant, Bora Bora',
        ),
      ],
    ),
    DestinationModel(
      id: 'fiji_islands',
      name: 'Fiji Islands',
      continent: 'Oceania',
      imageUrl: 'https://images.unsplash.com/photo-1483683804023-6ccdb62f86ef?auto=format&fit=crop&w=800&q=80',
      description: 'Famed for rugged landscapes, palm-lined beaches, and coral reefs with clear lagoons.',
      rating: 4.8,
      pricePerNight: 10500.0,
      location: 'Melanesia, South Pacific',
      details: 'Fiji is an archipelago of more than 300 islands in the South Pacific.',
      activities: ['Coral Reef Snorkeling Cruise', 'Kava Cultural Ceremony', 'Sigatoka River Safari', 'Mud Pool & Hot Springs Visit'],
      localCuisine: [
        CuisineModel(
          name: 'Fijian Lovo Feast',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Traditional • Underground Oven',
          description: 'Meats, fish, and root vegetables wrapped in banana leaves and slow-cooked over hot underground stones.',
          recommendedPlace: 'Denarau Island Cultural Feast',
        ),
      ],
    ),
    DestinationModel(
      id: 'great_barrier_reef',
      name: 'Great Barrier Reef',
      continent: 'Oceania',
      imageUrl: 'https://images.unsplash.com/photo-1546026423-cc4642628d2b?auto=format&fit=crop&w=800&q=80',
      description: 'The world\'s largest coral reef system, so immense it is visible from space.',
      rating: 4.9,
      pricePerNight: 15000.0,
      location: 'Queensland, Australia',
      details: 'The Great Barrier Reef is composed of over 2,900 individual reefs and 900 islands stretching over 2,300 kilometres.',
      activities: ['Outer Reef Diving Voyage', 'Scenic Helicopter Reef Flyover', 'Glass Bottom Boat Cruise', 'Green Island Day Explorations'],
      localCuisine: [
        CuisineModel(
          name: 'Barramundi & Macadamia Crust',
          imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
          tag: 'Fresh Seafood',
          description: 'Seared Australian wild barramundi fish fillet coated in a crunchy macadamia nut and herb crust.',
          recommendedPlace: 'Cairns Esplanade Seafood Grill',
        ),
      ],
    ),
  ];

  // List of continents
  List<String> get continents => ['Asia', 'Europe', 'Africa', 'Americas', 'Oceania'];

  // Retrieve destinations filtered by continent
  List<DestinationModel> getDestinationsByContinent(String continentName) {
    return _destinations.where((d) => d.continent.toLowerCase() == continentName.toLowerCase()).toList();
  }

  // Filter destinations by multi-criteria (query, max price in ₹, min rating)
  List<DestinationModel> filterDestinations({
    String? query,
    String? continent,
    double? maxPrice,
    double? minRating,
  }) {
    return _destinations.where((d) {
      if (continent != null && continent.isNotEmpty && continent != 'All' && d.continent.toLowerCase() != continent.toLowerCase()) {
        return false;
      }
      if (query != null && query.isNotEmpty) {
        final q = query.toLowerCase();
        final matches = d.name.toLowerCase().contains(q) || 
                        d.location.toLowerCase().contains(q) || 
                        d.continent.toLowerCase().contains(q);
        if (!matches) return false;
      }
      if (maxPrice != null && maxPrice > 0 && d.pricePerNight > maxPrice) {
        return false;
      }
      if (minRating != null && minRating > 0 && d.rating < minRating) {
        return false;
      }
      return true;
    }).toList();
  }

  // Search destinations
  List<DestinationModel> searchDestinations(String query) {
    return filterDestinations(query: query);
  }

  // Get single destination by ID
  DestinationModel? getDestinationById(String id) {
    try {
      return _destinations.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  // Get Nearby Hotel Suggestions for a destination in Rupee rates (₹)
  List<HotelModel> getSuggestedHotels(String destinationId) {
    return [
      HotelModel(
        id: '${destinationId}_hotel_1',
        name: 'The Obsidian Grand Resort',
        imageUrl: AppAssets.hotel1,
        rating: 4.9,
        pricePerNight: 18500.0,
        amenities: ['Wifi', 'Pool', 'Spa', 'Gym', 'Bar', 'Beach Access'],
        reviewsCount: 184,
      ),
      HotelModel(
        id: '${destinationId}_hotel_2',
        name: 'Aetheria Boutique Hotel',
        imageUrl: AppAssets.hotel2,
        rating: 4.7,
        pricePerNight: 12000.0,
        amenities: ['Wifi', 'Pool', 'Valet Parking', 'Fine Dining'],
        reviewsCount: 92,
      ),
      HotelModel(
        id: '${destinationId}_hotel_3',
        name: 'Vespera Wilderness Lodge',
        imageUrl: AppAssets.hotel3,
        rating: 4.8,
        pricePerNight: 14500.0,
        amenities: ['Wifi', 'Fire Pit', 'Hiking Trails', 'Spa', 'All Inclusive'],
        reviewsCount: 145,
      ),
    ];
  }

  // Get Tour Guides for a destination in Rupee rates (₹)
  List<GuideModel> getSuggestedGuides(String destinationId) {
    return [
      GuideModel(
        id: '${destinationId}_guide_1',
        name: 'Sophia Sterling',
        avatarUrl: AppAssets.mockGuide1,
        languages: 'English, French, Spanish',
        rating: 4.9,
        verified: true,
        pricePerDay: 3500.0,
        bio: 'Local historian and adventurer with 6+ years leading custom treks. Specializing in off-the-beaten-path trails and culinary secrets.',
      ),
      GuideModel(
        id: '${destinationId}_guide_2',
        name: 'Marcus Vance',
        avatarUrl: AppAssets.mockGuide2,
        languages: 'English, German, Japanese',
        rating: 4.8,
        verified: true,
        pricePerDay: 4200.0,
        bio: 'Outdoor photographer and survival expert. Let\'s explore hidden viewpoints and capture unforgettable memories at sunrise!',
      ),
      GuideModel(
        id: '${destinationId}_guide_3',
        name: 'Elena Rostova',
        avatarUrl: AppAssets.mockGuide3,
        languages: 'English, Russian, Mandarin',
        rating: 4.7,
        verified: false,
        pricePerDay: 2800.0,
        bio: 'Art director turned tour curator. Passionate about architecture, local folklore, and finding the best coffee spots.',
      ),
    ];
  }

  List<DestinationModel> get allDestinations => List.unmodifiable(_destinations);

  void loadPersistentDestinations(List<DestinationModel> loaded) {
    for (var d in loaded) {
      int idx = _destinations.indexWhere((orig) => orig.id == d.id);
      if (idx != -1) {
        _destinations[idx] = d;
      } else {
        _destinations.add(d);
      }
    }
  }

  void updateDestination(DestinationModel updated) {
    int idx = _destinations.indexWhere((d) => d.id == updated.id);
    if (idx != -1) {
      _destinations[idx] = updated;
    }
  }
}
