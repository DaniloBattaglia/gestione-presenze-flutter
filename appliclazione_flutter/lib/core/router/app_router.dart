import 'package:appliclazione_flutter/core/router/placeholder.dart';
import 'package:appliclazione_flutter/features/auth/presentation/login_page.dart';
import 'package:flutter/material.dart';
import '../../models/user_role.dart';
import '../../features/dashboard/presentation/dipendente_dashboard.dart';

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
        return const DipendenteDashboard();

      default:
        return const LoginPage();
    }
  }
}
