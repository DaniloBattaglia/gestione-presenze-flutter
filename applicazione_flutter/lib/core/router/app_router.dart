import 'package:applicazione_flutter/features/auth/domain/presentation/login_page.dart';
import 'package:applicazione_flutter/features/dashboard/presentation/registro_globale.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Widget getInitialPage({required bool isLoggedIn}) {
    if (!isLoggedIn) {
      return const LoginPage();
    }

    return const RegistroGlobale();
  }
}
