import 'package:flutter/material.dart';

import '../shared/styles/colors.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.grey,
      appBar: AppBar(backgroundColor: ColorManager.grey),
      body: Center(child: Text('Chat Screen')),
    );
  }
}
