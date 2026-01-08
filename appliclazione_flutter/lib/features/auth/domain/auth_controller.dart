import 'package:flutter/material.dart';
import '../../../models/user_role.dart';

class AuthController extends ChangeNotifier {
  bool _isLoggedIn = false;
  UserRole? _role;

  bool get isLoggedIn => _isLoggedIn;
  UserRole? get role => _role;

  void loginAs(UserRole role) {
    _isLoggedIn = true;
    _role = role;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _role = null;
    notifyListeners();
  }
}
