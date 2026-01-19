import 'package:flutter/material.dart';

class AggiungiPersonaDialog extends StatefulWidget {
  const AggiungiPersonaDialog({super.key});

  @override
  State<AggiungiPersonaDialog> createState() => _AggiungiPersonaDialogState();
}

class _AggiungiPersonaDialogState extends State<AggiungiPersonaDialog> {
  final TextEditingController nomeController = TextEditingController();
  String ruolo = 'dipendente';

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuova persona'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nomeController,
            decoration: const InputDecoration(labelText: 'Nome completo'),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: ruolo,
            decoration: const InputDecoration(labelText: 'Ruolo'),
            items: const [
              DropdownMenuItem(value: 'dipendente', child: Text('Dipendente')),
              DropdownMenuItem(
                value: 'responsabile',
                child: Text('Responsabile'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  ruolo = value;
                });
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annulla'),
        ),
        ElevatedButton(onPressed: _salva, child: const Text('Salva')),
      ],
    );
  }

  void _salva() {
    final nome = nomeController.text.trim();

    if (nome.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Il nome è obbligatorio'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.pop(context, {'nome': nome, 'ruolo': ruolo});
  }
}
