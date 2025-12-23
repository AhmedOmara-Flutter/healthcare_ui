import 'package:flutter/material.dart';

import '../shared/styles/colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.grey,
      appBar: AppBar(backgroundColor: ColorManager.grey),
      body: Center(child: Text('Settings Screen')),
    );
  }
}
