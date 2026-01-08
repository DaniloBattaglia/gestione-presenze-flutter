import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../domain/auth_controller.dart';
import '../../../models/user_role.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  void onLoginPressed() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    // ⏳ Simulazione chiamata backend
    await Future.delayed(const Duration(seconds: 2));

    final email = emailController.text;
    final password = passwordController.text;

    if (email == 'test@test.it' && password == '1234') {
      // 🔔 Aggiorna lo stato globale di autenticazione
      context.read<AuthController>().loginAs(UserRole.dipendente);
    } else {
      setState(() {
        isLoading = false;
        errorMessage = 'Credenziali non valide';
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
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 24),

              if (errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              ElevatedButton(
                onPressed: isLoading ? null : onLoginPressed,
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Accedi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
