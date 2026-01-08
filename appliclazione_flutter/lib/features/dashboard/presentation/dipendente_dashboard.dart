import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/auth/domain/auth_controller.dart';

class DipendenteDashboard extends StatelessWidget {
  const DipendenteDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Dipendente'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthController>().logout();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Saluto
            const Text(
              'Benvenuto 👋',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            const Text(
              'Qui puoi gestire le tue presenze',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // 🔹 Stato attuale
            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time),
                title: const Text('Stato di oggi'),
                subtitle: const Text('Non timbrato'),
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Azioni principali
            const Text(
              'Azioni rapide',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.login),
                    label: const Text('Timbratura IN'),
                    onPressed: () {
                      // TODO: collegare backend
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text('Timbratura OUT'),
                    onPressed: () {
                      // TODO: collegare backend
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 🔹 Placeholder futuro
            const Text(
              'Storico presenze',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            const Text(
              'Qui verrà mostrato lo storico delle presenze.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
