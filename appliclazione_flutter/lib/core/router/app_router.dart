import 'package:appliclazione_flutter/core/router/placeholder.dart';
import 'package:appliclazione_flutter/features/auth/presentation/login_page.dart';
import 'package:flutter/material.dart';
import '../../models/user_role.dart';

class AppRouter {
  static Widget getInitialPage({required bool isLoggedIn, UserRole? role}) {
    if (!isLoggedIn) {
      return const LoginPage();
    }

    switch (role) {
      case UserRole.admin:
        return const AdminDashboardPlaceholder();

      case UserRole.responsabile:
        return const ResponsabileDashboardPlaceholder();

      case UserRole.dipendente:
        return const DipendenteDashboardPlaceholder();

      default:
        return const LoginPage();
    }
  }
}
