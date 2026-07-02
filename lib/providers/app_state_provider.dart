import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/destination_model.dart';
import '../models/hotel_model.dart';
import '../models/guide_model.dart';
import '../models/booking_model.dart';
import '../controllers/auth_controller.dart';
import '../controllers/explore_controller.dart';
import '../controllers/booking_controller.dart';
import '../controllers/ai_controller.dart';
import '../core/utils/shared_prefs_helper.dart';

class AppStateProvider extends ChangeNotifier {
  final AuthController _authController = AuthController();
  final ExploreController _exploreController = ExploreController();
  final BookingController _bookingController = BookingController();
  final AIController _aiController = AIController();

  // --- Auth States ---
  UserModel? _currentUser;
  bool _isLoading = true;
  String? _authError;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthLoading => _isLoading;
  String? get authError => _authError;
  bool get isAdmin => _currentUser?.role == 'admin';

  // --- Bidirectional Real-Time Notifications ---
  String? _adminAlertBanner;
  String? _clientToastBanner;

  String? get adminAlertBanner => _adminAlertBanner;
  String? get clientToastBanner => _clientToastBanner;

  void clearAdminAlertBanner() {
    _adminAlertBanner = null;
    notifyListeners();
  }

  void clearClientToastBanner() {
    _clientToastBanner = null;
    notifyListeners();
  }

  // --- Explore States & Filters ---
  String _selectedContinent = 'Asia';
  List<DestinationModel> _filteredDestinations = [];
  DestinationModel? _selectedDestination;
  List<HotelModel> _suggestedHotels = [];
  List<GuideModel> _suggestedGuides = [];
  List<DestinationModel> _wishlist = [];

  // Filter criteria
  String _searchQuery = '';
  double _maxPriceFilter = 30000.0;
  double _minRatingFilter = 0.0;

  String get selectedContinent => _selectedContinent;
  List<DestinationModel> get filteredDestinations => _filteredDestinations;
  DestinationModel? get selectedDestination => _selectedDestination;
  List<HotelModel> get suggestedHotels => _suggestedHotels;
  List<GuideModel> get suggestedGuides => _suggestedGuides;
  List<DestinationModel> get wishlist => _wishlist;
  String get searchQuery => _searchQuery;
  double get maxPriceFilter => _maxPriceFilter;
  double get minRatingFilter => _minRatingFilter;

  // --- Booking / Cart States ---
  HotelModel? _selectedHotel;
  GuideModel? _selectedGuide;
  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  DateTime _endDate = DateTime.now().add(const Duration(days: 4));
  List<BookingModel> _bookingHistory = [];
  bool _isBookingLoading = false;

  HotelModel? get selectedHotel => _selectedHotel;
  GuideModel? get selectedGuide => _selectedGuide;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;
  List<BookingModel> get bookingHistory => _bookingHistory;
  bool get isBookingLoading => _isBookingLoading;

  int get bookingDurationInDays => _endDate.difference(_startDate).inDays <= 0 ? 1 : _endDate.difference(_startDate).inDays;

  // --- Global Admin Ledger States ---
  final List<BookingModel> _globalAdminBookings = [];
  List<BookingModel> get globalAdminBookings => _globalAdminBookings;

  // Analytics Metrics
  double get totalRevenue {
    double sum = 0.0;
    for (var b in _globalAdminBookings) {
      if (b.status == 'approved' || b.status == 'Approved' || b.status == 'confirmed' || b.status == 'completed') {
        sum += b.totalAmount;
      }
    }
    return sum;
  }

  int get pendingApprovalsCount => _globalAdminBookings.where((b) => b.status == 'Paid & Pending Approval' || b.status == 'pending').length;
  int get activeToursCount => _globalAdminBookings.where((b) => b.status == 'approved' || b.status == 'Approved' || b.status == 'confirmed').length;
  int get totalClientsCount => 34;

  // --- AI & Messaging Stream States ---
  final List<AIChatMessage> _aiMessages = [];
  final StreamController<String> _guideChatStreamController = StreamController<String>.broadcast();

  List<AIChatMessage> get aiMessages => _aiMessages;
  Stream<String> get guideChatStream => _guideChatStreamController.stream;

  // --- Constructor ---
  AppStateProvider() {
    _initApp();
  }

  Future<void> _initApp() async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentUser = await _authController.getCurrentUser();
      _loadPersistentDestinations();
      _filteredDestinations = _exploreController.getDestinationsByContinent(_selectedContinent);
      _loadPersistentBookings();

      if (_currentUser != null) {
        await loadBookingHistory();
      }
    } catch (e) {
      _authError = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _loadPersistentDestinations() {
    final stored = SharedPrefsHelper.getDestinationsDatabase();
    if (stored.isNotEmpty) {
      final loaded = stored.map((m) => DestinationModel.fromMap(m)).toList();
      _exploreController.loadPersistentDestinations(loaded);
    }
  }

  void updateDestinationPackage(DestinationModel updated) {
    _exploreController.updateDestination(updated);
    if (_selectedDestination?.id == updated.id) {
      _selectedDestination = updated;
    }
    _applyFilters();
    final maps = _exploreController.allDestinations.map((d) => d.toMap()).toList();
    SharedPrefsHelper.saveDestinationsDatabase(maps);
    notifyListeners();
  }

  void _loadPersistentBookings() {
    final stored = SharedPrefsHelper.getBookingsDatabase();
    if (stored.isNotEmpty) {
      _globalAdminBookings.clear();
      _globalAdminBookings.addAll(stored.map((m) => BookingModel.fromMap(m)).toList());
    } else {
      _initMockAdminLedger();
    }
  }

  void _syncBookingsToStorage() {
    final maps = _globalAdminBookings.map((b) => b.toMap()).toList();
    SharedPrefsHelper.saveBookingsDatabase(maps);
  }

  void _initMockAdminLedger() {
    final kyoto = _exploreController.getDestinationById('kyoto_japan');
    final rome = _exploreController.getDestinationById('rome_italy');
    final serengeti = _exploreController.getDestinationById('serengeti_tanzania');

    if (kyoto != null) {
      _globalAdminBookings.add(BookingModel(
        id: 'adm_b1',
        destination: kyoto,
        hotel: HotelModel(id: 'h1', name: 'The Obsidian Grand Resort', imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=500&q=80', rating: 4.9, pricePerNight: 18500, amenities: ['Wifi', 'Spa'], reviewsCount: 88),
        guide: null,
        startDate: DateTime.now().add(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 9)),
        totalAmount: 112000.0,
        status: 'Paid & Pending Approval',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ));
    }

    if (rome != null) {
      _globalAdminBookings.add(BookingModel(
        id: 'adm_b2',
        destination: rome,
        hotel: null,
        guide: GuideModel(id: 'g1', name: 'Marcus Vance', avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80', languages: 'English, German', rating: 4.8, verified: true, pricePerDay: 4200, bio: 'Expert guide.'),
        startDate: DateTime.now().add(const Duration(days: 12)),
        endDate: DateTime.now().add(const Duration(days: 15)),
        totalAmount: 52000.0,
        status: 'Paid & Pending Approval',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ));
    }

    if (serengeti != null) {
      _globalAdminBookings.add(BookingModel(
        id: 'adm_b3',
        destination: serengeti,
        hotel: null,
        guide: null,
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        endDate: DateTime.now().subtract(const Duration(days: 5)),
        totalAmount: 110000.0,
        status: 'completed',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ));
    }

    _syncBookingsToStorage();
  }

  // --- Auth Actions ---
  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();

    try {
      _currentUser = await _authController.signIn(email, password);
      await loadBookingHistory();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _authError = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUp(String name, String email, String password) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();

    try {
      _currentUser = await _authController.signUp(name, email, password);
      await loadBookingHistory();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _authError = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProfile(String name, String avatarUrl, String bio) async {
    _isLoading = true;
    _authError = null;
    notifyListeners();
    try {
      _currentUser = await _authController.updateProfile(name, avatarUrl, bio);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _authError = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    await _authController.signOut();
    _currentUser = null;
    _bookingHistory.clear();
    _wishlist.clear();
    notifyListeners();
  }

  // --- Explore & Multi-criteria Filtering ---
  void selectContinent(String continentName) {
    _selectedContinent = continentName;
    _applyFilters();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setFilterCriteria({double? maxPrice, double? minRating}) {
    if (maxPrice != null) _maxPriceFilter = maxPrice;
    if (minRating != null) _minRatingFilter = minRating;
    _applyFilters();
  }

  void resetFilters() {
    _searchQuery = '';
    _maxPriceFilter = 30000.0;
    _minRatingFilter = 0.0;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredDestinations = _exploreController.filterDestinations(
      continent: _searchQuery.isNotEmpty ? 'All' : _selectedContinent,
      query: _searchQuery,
      maxPrice: _maxPriceFilter,
      minRating: _minRatingFilter,
    );
    notifyListeners();
  }

  void selectDestination(DestinationModel destination) {
    _selectedDestination = destination;
    _selectedHotel = null;
    _selectedGuide = null;
    
    _suggestedHotels = _exploreController.getSuggestedHotels(destination.id);
    _suggestedGuides = _exploreController.getSuggestedGuides(destination.id);
    
    _aiMessages.clear();
    _aiMessages.add(AIChatMessage(
      sender: 'ai',
      text: "Welcome to ${_selectedDestination!.name}! 🌟 I am your AI assistant. Ask me about local weather or secret hidden gems!",
      timestamp: DateTime.now(),
    ));

    notifyListeners();
  }

  // --- Wishlist / Favorites Actions ---
  bool isWishlisted(DestinationModel destination) {
    return _wishlist.any((d) => d.id == destination.id);
  }

  void toggleWishlist(DestinationModel destination) {
    final idx = _wishlist.indexWhere((d) => d.id == destination.id);
    if (idx != -1) {
      _wishlist.removeAt(idx);
    } else {
      _wishlist.add(destination);
    }
    if (_currentUser != null) {
      final ids = _wishlist.map((d) => d.id).toList();
      SharedPrefsHelper.saveAccountWishlist(_currentUser!.email, ids);
    }
    notifyListeners();
  }

  // --- Cart & Checkout Actions ---
  void selectHotel(HotelModel? hotel) {
    _selectedHotel = hotel;
    notifyListeners();
  }

  void selectGuide(GuideModel? guide) {
    _selectedGuide = guide;
    notifyListeners();
  }

  void setBookingDates(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  void setStayDuration(int days) {
    if (days < 1) days = 1;
    _endDate = _startDate.add(Duration(days: days));
    notifyListeners();
  }

  double get cartSubtotal {
    if (_selectedDestination == null) return 0.0;
    return _bookingController.calculateSubtotal(
      destination: _selectedDestination!,
      hotel: _selectedHotel,
      guide: _selectedGuide,
      days: bookingDurationInDays,
    );
  }

  double get cartTax => _bookingController.calculateTax(cartSubtotal);
  double get cartProcessingFee => _bookingController.processingFee;
  double get cartTotal {
    if (_selectedDestination == null) return 0.0;
    return _bookingController.calculateTotalAmount(
      destination: _selectedDestination!,
      hotel: _selectedHotel,
      guide: _selectedGuide,
      days: bookingDurationInDays,
    );
  }

  Future<void> loadBookingHistory() async {
    _loadPersistentBookings();
    if (_currentUser == null) return;

    // Load account-bound wishlist
    final wishIds = SharedPrefsHelper.getAccountWishlist(_currentUser!.email);
    _wishlist.clear();
    for (var id in wishIds) {
      final dest = _exploreController.getDestinationById(id);
      if (dest != null) _wishlist.add(dest);
    }

    try {
      final cloudHistory = await _bookingController.getBookingHistory(_currentUser!.uid);
      if (cloudHistory.isNotEmpty) {
        for (var b in cloudHistory) {
          int idx = _globalAdminBookings.indexWhere((g) => g.id == b.id);
          if (idx != -1) {
            _globalAdminBookings[idx] = b;
          } else {
            _globalAdminBookings.insert(0, b);
          }
        }
      }
    } catch (_) {}

    _bookingHistory = List.from(_globalAdminBookings);
    notifyListeners();
  }

  Future<bool> checkout() async {
    if (_currentUser == null || _selectedDestination == null) return false;
    _isBookingLoading = true;
    notifyListeners();

    try {
      final newBooking = await _bookingController.createBooking(
        userId: _currentUser!.uid,
        destination: _selectedDestination!,
        hotel: _selectedHotel,
        guide: _selectedGuide,
        startDate: _startDate,
        endDate: _endDate,
        totalAmount: cartTotal,
      );
      
      final paidBooking = BookingModel(
        id: newBooking.id,
        destination: newBooking.destination,
        hotel: newBooking.hotel,
        guide: newBooking.guide,
        startDate: newBooking.startDate,
        endDate: newBooking.endDate,
        totalAmount: newBooking.totalAmount,
        status: 'Paid & Pending Approval',
        createdAt: newBooking.createdAt,
      );

      _globalAdminBookings.insert(0, paidBooking);
      _bookingHistory.insert(0, paidBooking);
      _syncBookingsToStorage();
      
      final clientName = (_currentUser != null && _currentUser!.name.isNotEmpty) 
          ? _currentUser!.name 
          : 'Harshini';
      _adminAlertBanner = "New Booking Alert! $clientName has successfully paid ₹${cartTotal.toStringAsFixed(0)} for ${_selectedDestination!.name}. Action required.";

      _selectedHotel = null;
      _selectedGuide = null;
      _isBookingLoading = false;
      notifyListeners();
      return true;
    } catch (_) {
      _isBookingLoading = false;
      notifyListeners();
      return false;
    }
  }

  void populateMockHistory() {
    if (_currentUser == null) return;
    
    final kyoto = _exploreController.getDestinationById('kyoto_japan');
    final rome = _exploreController.getDestinationById('rome_italy');
    final serengeti = _exploreController.getDestinationById('serengeti_tanzania');
    
    final mockBookings = [
      if (kyoto != null)
        BookingModel(
          id: 'mock_b1',
          destination: kyoto,
          hotel: HotelModel(
            id: 'mock_h1',
            name: 'The Obsidian Grand Resort',
            imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=500&q=80',
            rating: 4.9,
            pricePerNight: 18500,
            amenities: ['Wifi', 'Spa'],
            reviewsCount: 88,
          ),
          guide: null,
          startDate: DateTime.now().subtract(const Duration(days: 45)),
          endDate: DateTime.now().subtract(const Duration(days: 41)),
          totalAmount: 112000.00,
          status: 'completed',
          createdAt: DateTime.now().subtract(const Duration(days: 45)),
        ),
      if (rome != null)
        BookingModel(
          id: 'mock_b2',
          destination: rome,
          hotel: null,
          guide: GuideModel(
            id: 'mock_g1',
            name: 'Marcus Vance',
            avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80',
            languages: 'English, German',
            rating: 4.8,
            verified: true,
            pricePerDay: 4200,
            bio: 'Expert guide.',
          ),
          startDate: DateTime.now().subtract(const Duration(days: 20)),
          endDate: DateTime.now().subtract(const Duration(days: 18)),
          totalAmount: 52000.00,
          status: 'Paid & Pending Approval',
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
        ),
      if (serengeti != null)
        BookingModel(
          id: 'mock_b3',
          destination: serengeti,
          hotel: null,
          guide: null,
          startDate: DateTime.now().add(const Duration(days: 15)),
          endDate: DateTime.now().add(const Duration(days: 20)),
          totalAmount: 110000.00,
          status: 'Approved',
          createdAt: DateTime.now(),
        ),
    ];
    
    _bookingHistory.removeWhere((b) => b.id.startsWith('mock_'));
    _bookingHistory.addAll(mockBookings);
    _globalAdminBookings.removeWhere((b) => b.id.startsWith('mock_'));
    _globalAdminBookings.addAll(mockBookings);
    _syncBookingsToStorage();
    notifyListeners();
  }

  // --- ADMIN ACTIONS & REAL-TIME NOTIFICATIONS ---
  void approveBooking(String bookingId) {
    String destinationName = 'your destination';
    int adminIdx = _globalAdminBookings.indexWhere((b) => b.id == bookingId);
    if (adminIdx != -1) {
      final old = _globalAdminBookings[adminIdx];
      destinationName = old.destination.name;
      _globalAdminBookings[adminIdx] = BookingModel(
        id: old.id,
        destination: old.destination,
        hotel: old.hotel,
        guide: old.guide,
        startDate: old.startDate,
        endDate: old.endDate,
        totalAmount: old.totalAmount,
        status: 'Approved',
        createdAt: old.createdAt,
      );
    }

    int clientIdx = _bookingHistory.indexWhere((b) => b.id == bookingId);
    if (clientIdx != -1) {
      final old = _bookingHistory[clientIdx];
      _bookingHistory[clientIdx] = BookingModel(
        id: old.id,
        destination: old.destination,
        hotel: old.hotel,
        guide: old.guide,
        startDate: old.startDate,
        endDate: old.endDate,
        totalAmount: old.totalAmount,
        status: 'Approved',
        createdAt: old.createdAt,
      );
    }

    _syncBookingsToStorage();
    _clientToastBanner = "Pack your bags! Your tour to $destinationName has been officially approved by Destino Admins! Check your Profile for your Ticket.";

    notifyListeners();
  }

  void rejectBooking(String bookingId, String reason) {
    int adminIdx = _globalAdminBookings.indexWhere((b) => b.id == bookingId);
    if (adminIdx != -1) {
      final old = _globalAdminBookings[adminIdx];
      _globalAdminBookings[adminIdx] = BookingModel(
        id: old.id,
        destination: old.destination,
        hotel: old.hotel,
        guide: old.guide,
        startDate: old.startDate,
        endDate: old.endDate,
        totalAmount: old.totalAmount,
        status: 'Rejected',
        createdAt: old.createdAt,
      );
    }

    int clientIdx = _bookingHistory.indexWhere((b) => b.id == bookingId);
    if (clientIdx != -1) {
      final old = _bookingHistory[clientIdx];
      _bookingHistory[clientIdx] = BookingModel(
        id: old.id,
        destination: old.destination,
        hotel: old.hotel,
        guide: old.guide,
        startDate: old.startDate,
        endDate: old.endDate,
        totalAmount: old.totalAmount,
        status: 'Rejected',
        createdAt: old.createdAt,
      );
    }

    _syncBookingsToStorage();
    notifyListeners();
  }

  // --- AI Chat Actions ---
  Future<void> sendAIMessage(String text) async {
    if (text.trim().isEmpty) return;

    _aiMessages.add(AIChatMessage(
      sender: 'user',
      text: text,
      timestamp: DateTime.now(),
    ));
    notifyListeners();

    final responseText = await _aiController.generateResponse(
      userPrompt: text,
      destinationName: _selectedDestination?.name ?? 'Destino AI',
    );

    _aiMessages.add(AIChatMessage(
      sender: 'ai',
      text: responseText,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }

  // --- Guide Chat Handlers ---
  final Map<String, List<Map<String, dynamic>>> _guideMessagesMap = {};
  final Map<String, StreamController<List<Map<String, dynamic>>>> _guideStreamControllers = {};

  Stream<List<Map<String, dynamic>>> getGuideChatStream(String guideId) {
    if (!_guideStreamControllers.containsKey(guideId)) {
      _guideStreamControllers[guideId] = StreamController<List<Map<String, dynamic>>>.broadcast();
    }
    if (!_guideMessagesMap.containsKey(guideId)) {
      _guideMessagesMap[guideId] = [
        {
          'sender': 'guide',
          'text': 'Hello! I am your assigned local guide. Let me know if you have any questions regarding our upcoming tour!',
          'time': '10:00 AM',
        }
      ];
    }
    Future.microtask(() {
      _guideStreamControllers[guideId]?.add(List.from(_guideMessagesMap[guideId]!));
    });
    return _guideStreamControllers[guideId]!.stream;
  }

  void sendGuideMessage(String guideId, String text) {
    if (text.trim().isEmpty) return;
    if (!_guideMessagesMap.containsKey(guideId)) {
      _guideMessagesMap[guideId] = [];
    }
    _guideMessagesMap[guideId]!.add({
      'sender': 'user',
      'text': text,
      'time': '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
    });
    _guideStreamControllers[guideId]?.add(List.from(_guideMessagesMap[guideId]!));
    notifyListeners();

    Timer(const Duration(seconds: 1), () {
      _guideMessagesMap[guideId]!.add({
        'sender': 'guide',
        'text': 'Got your message! I will make sure everything is arranged for our schedule.',
        'time': '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
      });
      _guideStreamControllers[guideId]?.add(List.from(_guideMessagesMap[guideId]!));
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _guideChatStreamController.close();
    for (var controller in _guideStreamControllers.values) {
      controller.close();
    }
    super.dispose();
  }
}
