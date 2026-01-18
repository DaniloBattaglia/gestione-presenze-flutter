import 'package:applicazione_flutter/features/auth/domain/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  Future<void> onLoginPressed() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final success = await context.read<AuthController>().login(
      usernameController.text,
      passwordController.text,
    );

    if (!success) {
      setState(() {
        errorMessage = 'Credenziali non valide';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Login', style: TextStyle(fontSize: 28)),
              const SizedBox(height: 24),

              TextField(
                controller: usernameController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 24),

              if (errorMessage != null)
                Text(errorMessage!, style: const TextStyle(color: Colors.red)),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: isLoading ? null : onLoginPressed,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Accedi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
