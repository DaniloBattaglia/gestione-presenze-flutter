import 'package:flutter/material.dart';
import '../../auth/data/auth_service.dart';

class AuthController extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _token;

  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;

  Future<bool> login(String username, String password) async {
    try {
      _token = await AuthService.login(username, password);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    } catch (_) {
      _isLoggedIn = false;
      _token = null;
      return false;
    }
  }

  void logout() {
    _isLoggedIn = false;
    _token = null;
    notifyListeners();
  }
}
