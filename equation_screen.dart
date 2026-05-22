import 'package:flutter/material.dart';

class EquationScreen extends StatelessWidget {
  final String equationName;
  const EquationScreen({super.key, required this.equationName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(equationName)),
      body: Center(
        child: Text(
          "This is where the AR Animation for $equationName will appear",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
