import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
    final jsonString = await rootBundle.loadString('assets/mock/presenze.json');
    setState(() {
      data = jsonDecode(jsonString);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Registro Presenze')),
      body: const Center(child: Text('Registro caricato')),
    );
  }
}
