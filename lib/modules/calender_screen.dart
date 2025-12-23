import 'package:flutter/material.dart';

import '../shared/styles/colors.dart';

class CalenderScreen extends StatelessWidget {
  const CalenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.grey,
      appBar: AppBar(backgroundColor: ColorManager.grey),
      body: Center(child: Text('Calender Screen')),
    );
  }
}
