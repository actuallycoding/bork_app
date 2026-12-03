import 'package:bork_app/widgets/beach_background.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Home Screen')),
      body: BeachBackground(
        child: const Center(child: Text('Welcome to the Home Screen!')),
      ),
    );
  }
}
