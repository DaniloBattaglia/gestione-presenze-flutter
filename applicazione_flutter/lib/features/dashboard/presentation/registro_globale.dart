import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'presenza_cella.dart';
import 'dart:html' as html;

class RegistroGlobale extends StatefulWidget {
  const RegistroGlobale({super.key});

  @override
  State<RegistroGlobale> createState() => _RegistroGlobaleState();
}

class _RegistroGlobaleState extends State<RegistroGlobale> {
  Map<String, dynamic>? data;

  @override
  void initState() {
    super.initState();
    _loadJson();
  }

  Future<void> _loadJson() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/mock/presenze.json',
      );

      setState(() {
        data = jsonDecode(jsonString);
      });
    } catch (e) {
      setState(() {
        data = {};
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final List persone = data?['persone'] ?? [];
    final int giorniNelMese = data?['giorniNelMese'] ?? 0;

    void scaricaExcel() {
      const url = 'http://localhost:8080/api/presenze/export/excel';
      html.window.open(url, '_blanck');
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Registro Presenze - ${data!['mese']} ${data!['anno']}'),
        actions: [
          IconButton(
            tooltip: "Scarica EXCEL",
            icon: const Icon(Icons.download),
            onPressed: scaricaExcel,
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 HEADER GIORNI
            Row(
              children: [
                const SizedBox(width: 160),
                for (int i = 1; i <= giorniNelMese; i++) _DayHeader(day: i),
              ],
            ),
            const Divider(height: 1),

            // 🔹 RIGHE PERSONE
            for (final persona in persone)
              Row(
                children: [
                  // Nome
                  SizedBox(
                    width: 160,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        persona['nome'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  // Celle giorni
                  for (int i = 1; i <= giorniNelMese; i++)
                    PresenzaCella(
                      editable: true,
                      statoIniziale: persona['presenze']?[i.toString()],
                    ),
                ],
              ),
          ],
        ),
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
