import 'package:flutter/material.dart';

enum StatoPresenza { presente, assente, giustificato, vuoto }

class PresenzaCella extends StatefulWidget {
  final bool editable;

  const PresenzaCella({super.key, required this.editable});

  @override
  State<PresenzaCella> createState() => _PresenzaCellaState();
}

class _PresenzaCellaState extends State<PresenzaCella> {
  StatoPresenza stato = StatoPresenza.vuoto;

  void _cambiaStato() {
    if (!widget.editable) return;

    setState(() {
      stato =
          StatoPresenza.values[(stato.index + 1) % StatoPresenza.values.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.editable ? _cambiaStato : null,
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: _coloreStato(),
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Color _coloreStato() {
    switch (stato) {
      case StatoPresenza.presente:
        return Colors.green.shade300;
      case StatoPresenza.assente:
        return Colors.red.shade300;
      case StatoPresenza.giustificato:
        return Colors.orange.shade300;
      case StatoPresenza.vuoto:
        return Colors.white;
    }
  }
}
