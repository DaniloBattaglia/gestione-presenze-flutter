import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:applicazione_flutter/features/persona/data/persone_service.dart';
import 'package:applicazione_flutter/features/persona/presentation/aggiungi_persona_dialog.dart';
import '../../auth/domain/auth_controller.dart';
import '../../auth/data/presenze_service.dart';
import 'presenza_cella.dart';

class RegistroGlobale extends StatefulWidget {
  const RegistroGlobale({super.key});

  @override
  State<RegistroGlobale> createState() => _RegistroGlobaleState();
}

class _RegistroGlobaleState extends State<RegistroGlobale> {
  List<Map<String, dynamic>> persone = [];
  bool isLoading = true;

  final int giorniNelMese = 31;

  @override
  void initState() {
    super.initState();
    _caricaPersone();
  }

  Future<void> _caricaPersone() async {
    final auth = context.read<AuthController>();

    try {
      final result = await PersoneService.getPersone(auth.token!);

      setState(() {
        persone = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        persone = [];
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro Presenze'),
        actions: [
          IconButton(
            tooltip: 'Aggiungi persona',
            icon: const Icon(Icons.person_add),
            onPressed: _aggiungiPersona,
          ),
          IconButton(
            tooltip: 'Scarica Excel',
            icon: const Icon(Icons.download),
            onPressed: auth.token == null
                ? null
                : () => PresenzeService.scaricaExcel(auth.token!),
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: auth.logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER GIORNI
            Row(
              children: [
                const SizedBox(width: 160),
                for (int i = 1; i <= giorniNelMese; i++) _DayHeader(day: i),
              ],
            ),
            const Divider(height: 1),

            // RIGHE PERSONE
            for (int p = 0; p < persone.length; p++)
              Row(
                children: [
                  SizedBox(
                    width: 160,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        persone[p]['nome'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  for (int g = 1; g <= giorniNelMese; g++)
                    PresenzaCella(editable: true, statoIniziale: null),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // 🔹 AGGIUNTA PERSONA → BACKEND
  Future<void> _aggiungiPersona() async {
    final auth = context.read<AuthController>();

    final result = await showDialog(
      context: context,
      builder: (_) => const AggiungiPersonaDialog(),
    );

    if (result != null) {
      try {
        await PersoneService.creaPersona(
          token: auth.token!,
          nome: result['nome'],
          ruolo: result['ruolo'],
        );

        await _caricaPersone(); // ricarica dal backend
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Errore creazione persona'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
