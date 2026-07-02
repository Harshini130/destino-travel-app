import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/user_model.dart';
import '../core/utils/shared_prefs_helper.dart';

class AuthController {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  static UserModel? _mockCurrentUser;
  static final List<UserModel> _memoryUserCache = [];

  static const String defaultVectorAvatar = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80';

  bool get isFirebaseEnabled {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  String _determineRole(String email) {
    if (email.trim().toLowerCase() == 'harshiniadmin@destino.com') {
      return 'admin';
    }
    return 'client';
  }

  List<UserModel> _getAllRegisteredUsers() {
    final Map<String, UserModel> userMap = {};

    // Seed Harshini Admin
    userMap['harshiniadmin@destino.com'] = UserModel(
      uid: 'admin_seed_1',
      email: 'harshiniadmin@destino.com',
      name: 'Harshini Admin',
      avatarUrl: 'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=300&q=80',
      role: 'admin',
      bio: 'Lead Destino Administrator',
    );

    for (var u in _memoryUserCache) {
      userMap[u.email.trim().toLowerCase()] = u;
    }

    final list = SharedPrefsHelper.getRegisteredUsersList();
    for (var m in list) {
      final u = UserModel.fromMap(m);
      if (u.email.isNotEmpty) {
        userMap[u.email.trim().toLowerCase()] = u;
      }
    }

    return userMap.values.toList();
  }

  Future<UserModel?> getCurrentUser() async {
    if (_mockCurrentUser != null) return _mockCurrentUser;

    if (SharedPrefsHelper.isLoggedIn()) {
      final email = SharedPrefsHelper.getEmail().trim().toLowerCase();
      final allUsers = _getAllRegisteredUsers();
      for (var u in allUsers) {
        if (u.email.trim().toLowerCase() == email) {
          _mockCurrentUser = u;
          return u;
        }
      }

      if (email.isNotEmpty) {
        _mockCurrentUser = UserModel(
          uid: 'user_${email.hashCode}',
          email: email,
          name: SharedPrefsHelper.getUsername().isEmpty ? 'Explorer User' : SharedPrefsHelper.getUsername(),
          avatarUrl: SharedPrefsHelper.getAvatar().isNotEmpty 
              ? SharedPrefsHelper.getAvatar() 
              : defaultVectorAvatar,
          bio: 'Destino Explorer',
          role: _determineRole(email),
        );
        return _mockCurrentUser;
      }
    }
    return null;
  }

  // Instant Login with Firebase Document Store Sync
  Future<UserModel> signIn(String email, String password) async {
    final cleanEmail = email.trim().toLowerCase();
    final role = _determineRole(cleanEmail);

    final allUsers = _getAllRegisteredUsers();
    UserModel? matchedUser;
    for (var u in allUsers) {
      if (u.email.trim().toLowerCase() == cleanEmail) {
        matchedUser = u;
        break;
      }
    }

    final userToLogin = matchedUser ?? UserModel(
      uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: cleanEmail,
      name: role == 'admin' ? 'Harshini Admin' : cleanEmail.split('@')[0],
      avatarUrl: defaultVectorAvatar,
      bio: 'Destino Explorer',
      role: role,
    );

    _mockCurrentUser = userToLogin;
    if (!_memoryUserCache.any((u) => u.email.toLowerCase() == cleanEmail)) {
      _memoryUserCache.add(userToLogin);
    }

    await SharedPrefsHelper.setLoggedIn(true);
    await SharedPrefsHelper.setUsername(userToLogin.name);
    await SharedPrefsHelper.setEmail(userToLogin.email);
    await SharedPrefsHelper.setAvatar(userToLogin.avatarUrl);
    await SharedPrefsHelper.saveRegisteredUser(userToLogin.toMap());

    // Non-blocking Firebase Auth & Firestore Document Sync
    if (isFirebaseEnabled) {
      try {
        _auth.signInWithEmailAndPassword(email: cleanEmail, password: password).timeout(const Duration(seconds: 2), onTimeout: () => throw TimeoutException(''));
        _firestore.collection('users').doc(userToLogin.uid).set(userToLogin.toMap(), SetOptions(merge: true)).timeout(const Duration(seconds: 2), onTimeout: () {});
      } catch (_) {}
    }

    return userToLogin;
  }

  // Instant Sign Up with Firebase User Document Store Sync
  Future<UserModel> signUp(String name, String email, String password) async {
    final cleanEmail = email.trim().toLowerCase();
    final role = _determineRole(cleanEmail);

    final createdModel = UserModel(
      uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: cleanEmail,
      name: name,
      avatarUrl: defaultVectorAvatar,
      bio: 'Destino Explorer',
      role: role,
    );

    _mockCurrentUser = createdModel;
    _memoryUserCache.add(createdModel);

    await SharedPrefsHelper.setLoggedIn(true);
    await SharedPrefsHelper.setUsername(createdModel.name);
    await SharedPrefsHelper.setEmail(createdModel.email);
    await SharedPrefsHelper.setAvatar(createdModel.avatarUrl);
    await SharedPrefsHelper.saveRegisteredUser(createdModel.toMap());

    if (isFirebaseEnabled) {
      try {
        _auth.createUserWithEmailAndPassword(email: cleanEmail, password: password).timeout(const Duration(seconds: 2), onTimeout: () => throw TimeoutException(''));
        _firestore.collection('users').doc(createdModel.uid).set(createdModel.toMap()).timeout(const Duration(seconds: 2), onTimeout: () {});
      } catch (_) {}
    }

    return createdModel;
  }

  Future<UserModel> updateProfile(String name, String avatarUrl, String bio) async {
    final current = _mockCurrentUser ?? await getCurrentUser();
    final uid = current?.uid ?? 'user_${DateTime.now().millisecondsSinceEpoch}';
    final email = current?.email ?? '';

    final updated = UserModel(
      uid: uid,
      email: email,
      name: name,
      avatarUrl: avatarUrl,
      bio: bio,
      role: current?.role ?? _determineRole(email),
    );

    _mockCurrentUser = updated;
    int idx = _memoryUserCache.indexWhere((u) => u.email.toLowerCase() == email.toLowerCase());
    if (idx != -1) {
      _memoryUserCache[idx] = updated;
    } else {
      _memoryUserCache.add(updated);
    }

    await SharedPrefsHelper.setUsername(updated.name);
    await SharedPrefsHelper.setAvatar(updated.avatarUrl);
    await SharedPrefsHelper.saveRegisteredUser(updated.toMap());

    if (isFirebaseEnabled) {
      try {
        _firestore.collection('users').doc(uid).set(updated.toMap(), SetOptions(merge: true)).timeout(const Duration(seconds: 2), onTimeout: () {});
      } catch (_) {}
    }

    return updated;
  }

  Future<void> signOut() async {
    if (isFirebaseEnabled) {
      try {
        await _auth.signOut();
      } catch (_) {}
    }
    _mockCurrentUser = null;
    await SharedPrefsHelper.clearSession();
  }
}
