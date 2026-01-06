import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'state/app_state.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AppState appState = AppState();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce',
      home: HomeScreen(appState: appState),
    );
  }
}
