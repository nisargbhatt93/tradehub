import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../data/services/hive_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  AuthProvider() {
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final userId = HiveService.currentUserId;
    if (userId != null) {
      _currentUser = HiveService.getUser(userId);
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Mock delay
    await Future.delayed(const Duration(seconds: 1));

    final user = HiveService.getUserByEmail(email);
    if (user != null && user.password == password) {
      _currentUser = user;
      HiveService.setLoggedIn(user.id);
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Mock delay
    await Future.delayed(const Duration(seconds: 1));

    final existing = HiveService.getUserByEmail(email);
    if (existing != null) {
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final newUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      password: password,
      joinedAt: DateTime.now(),
    );

    HiveService.saveUser(newUser);
    _currentUser = newUser;
    HiveService.setLoggedIn(newUser.id);
    
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void logout() {
    HiveService.logout();
    _currentUser = null;
    notifyListeners();
  }

  void updateProfile(UserModel updatedUser) {
    HiveService.saveUser(updatedUser);
    _currentUser = updatedUser;
    notifyListeners();
  }
}
