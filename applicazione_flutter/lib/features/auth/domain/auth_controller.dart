import 'package:flutter/material.dart';
import '../data/auth_service.dart';

class AuthController extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _token;

  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;

  Future<bool> login(String username, String password) async {
    try {
      final response = await AuthService.login(username, password);
      _token = response['token'];
      _isLoggedIn = true;
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  void logout() {
    _isLoggedIn = false;
    _token = null;
    notifyListeners();
  }
}
