import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenido Ingeniero​')),
      body: const Center(
        child: Text(
          'Validaciones exitosas',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
