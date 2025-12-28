import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Aqui poderia haver validação de formulário, API etc.
            Navigator.pushReplacementNamed(context, '/home');
          },
          child: const Text('Entrar'),
        ),
      ),
    );
  }
}
