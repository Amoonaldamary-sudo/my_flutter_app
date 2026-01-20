import 'package:flutter/material.dart';

class NewChatPage extends StatelessWidget {
  const NewChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
      ),
      body: const Center(
        child: Text(
          "محادثة جديدة",
          style: TextStyle(color: Colors.white54, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}