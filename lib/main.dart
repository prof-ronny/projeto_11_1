import 'package:flutter/material.dart';

import 'login_page.dart';
import 'home_page.dart';
import 'detalhes_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navegação com Navigator',
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/detalhes': (context) => const DetalhesPage(),
      },
    );
  }
}
