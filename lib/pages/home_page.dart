import 'package:flutter/material.dart';
import 'package:bork_app/widgets/beach_background.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('Home Screen')),
      body: BeachBackground(
        child: Center(child: Text('Welcome to the Home Screen!')),
      ),
    );
  }
}
