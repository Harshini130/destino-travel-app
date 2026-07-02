import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/strings.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Login State
  static Future<bool> setLoggedIn(bool isLoggedIn) async {
    return await _prefs?.setBool(AppStrings.keyIsLoggedIn, isLoggedIn) ?? false;
  }

  static bool isLoggedIn() {
    return _prefs?.getBool(AppStrings.keyIsLoggedIn) ?? false;
  }

  // User Details
  static Future<bool> setUsername(String username) async {
    return await _prefs?.setString('user_name', username) ?? false;
  }

  static String getUsername() {
    return _prefs?.getString('user_name') ?? 'Traveler';
  }

  static Future<bool> setEmail(String email) async {
    return await _prefs?.setString('user_email', email) ?? false;
  }

  static String getEmail() {
    return _prefs?.getString('user_email') ?? '';
  }

  static Future<bool> setAvatar(String avatarUrl) async {
    return await _prefs?.setString('user_avatar', avatarUrl) ?? false;
  }

  static String getAvatar() {
    return _prefs?.getString('user_avatar') ?? '';
  }

  // Permanent Registered Accounts Database Store
  static Future<void> saveRegisteredUser(Map<String, dynamic> userMap) async {
    final list = getRegisteredUsersList();
    final email = (userMap['email'] ?? '').toString().toLowerCase();
    
    int existingIdx = list.indexWhere((u) => (u['email'] ?? '').toString().toLowerCase() == email);
    if (existingIdx != -1) {
      list[existingIdx] = userMap;
    } else {
      list.add(userMap);
    }

    final jsonString = jsonEncode(list);
    await _prefs?.setString('registered_users_db', jsonString);
  }

  static List<Map<String, dynamic>> getRegisteredUsersList() {
    final jsonString = _prefs?.getString('registered_users_db');
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      return [];
    }
  }

  // Permanent Admin Package Edits Database Store
  static Future<void> saveDestinationsDatabase(List<Map<String, dynamic>> destinations) async {
    final jsonString = jsonEncode(destinations);
    await _prefs?.setString('destinations_database_db', jsonString);
  }

  static List<Map<String, dynamic>> getDestinationsDatabase() {
    final jsonString = _prefs?.getString('destinations_database_db');
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      return [];
    }
  }

  // Permanent Bookings Database Store across Sessions & Logouts
  static Future<void> saveBookingsDatabase(List<Map<String, dynamic>> bookings) async {
    final jsonString = jsonEncode(bookings);
    await _prefs?.setString('bookings_database_db', jsonString);
  }

  static List<Map<String, dynamic>> getBookingsDatabase() {
    final jsonString = _prefs?.getString('bookings_database_db');
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      return [];
    }
  }

  // Permanent Account-Bound Itinerary Store
  static Future<void> saveAccountItinerary(String email, List<Map<String, dynamic>> items) async {
    final cleanEmail = email.trim().toLowerCase();
    final jsonString = jsonEncode(items);
    await _prefs?.setString('itinerary_$cleanEmail', jsonString);
    await _prefs?.setString('custom_itinerary_db', jsonString);
  }

  static List<Map<String, dynamic>> getAccountItinerary(String email) {
    final cleanEmail = email.trim().toLowerCase();
    final jsonString = _prefs?.getString('itinerary_$cleanEmail') ?? _prefs?.getString('custom_itinerary_db');
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      return [];
    }
  }

  // Permanent Account-Bound Favorites / Wishlist Store
  static Future<void> saveAccountWishlist(String email, List<String> destinationIds) async {
    final cleanEmail = email.trim().toLowerCase();
    final jsonString = jsonEncode(destinationIds);
    await _prefs?.setString('wishlist_$cleanEmail', jsonString);
  }

  static List<String> getAccountWishlist(String email) {
    final cleanEmail = email.trim().toLowerCase();
    final jsonString = _prefs?.getString('wishlist_$cleanEmail');
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((e) => e.toString()).toList();
    } catch (_) {
      return [];
    }
  }

  // Clear Active Session State
  static Future<void> clearSession() async {
    await _prefs?.remove(AppStrings.keyIsLoggedIn);
    await _prefs?.remove('user_name');
    await _prefs?.remove('user_email');
    await _prefs?.remove('user_avatar');
  }
}
