import 'package:flutter/material.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? mensagemRetorno;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Ao sair, limpa a pilha e volta para o login
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (mensagemRetorno != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                mensagemRetorno!,
                style: const TextStyle(color: Colors.green),
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                final itemId = index + 1;
                return ListTile(
                  title: Text('Item $itemId'),
                  subtitle: const Text('Toque para ver detalhes'),
                  onTap: () async {
                    final resultado = await Navigator.pushNamed(
                      context,
                      '/detalhes',
                      arguments: itemId,
                    );

                    if (resultado is String) {
                      setState(() {
                        mensagemRetorno = resultado;
                      });
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
