import 'package:applicazione_flutter/features/dashboard/presentation/presenza_cella.dart';
import 'package:flutter/material.dart';

class RegistroIndividuale extends StatelessWidget {
  const RegistroIndividuale({super.key});

  final int giorniNelMese = 31;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Le mie presenze')),
      body: Column(
        children: [
          // 🔹 Intestazione giorni
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                giorniNelMese,
                (index) => _DayHeader(day: index + 1),
              ),
            ),
          ),

          const Divider(height: 1),

          // 🔹 Riga unica (utente)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                giorniNelMese,
                (index) => const PresenzaCella(editable: false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  final int day;

  const _DayHeader({required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(4),
      child: Text('$day', style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
