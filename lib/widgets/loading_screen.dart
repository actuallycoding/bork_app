import 'package:flutter/material.dart';
import 'loading_indicator.dart'; 
import '../theme/app_content.dart';

class LoadingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(iconRoundPath),
                Image.asset(logoPath),
              ],
            ),
          ),
          Center(
            child: LoadingIndicator(),
          ),
        ],
      ),
    );
  }
}
