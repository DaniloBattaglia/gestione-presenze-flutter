import 'package:flutter/material.dart';

class LoginPagePlaceholder extends StatelessWidget {
  const LoginPagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('LOGIN')));
  }
}

class AdminDashboardPlaceholder extends StatelessWidget {
  const AdminDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('DASHBOARD ADMIN')));
  }
}

class ResponsabileDashboardPlaceholder extends StatelessWidget {
  const ResponsabileDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('DASHBOARD RESPONSABILE')));
  }
}

class DipendenteDashboardPlaceholder extends StatelessWidget {
  const DipendenteDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('DASHBOARD DIPENDENTE')));
  }
}

class UnknownRolePlaceholder extends StatelessWidget {
  const UnknownRolePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Errore: ruolo non riconosciuto',
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
