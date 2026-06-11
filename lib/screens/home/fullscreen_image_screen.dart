import 'dart:convert';
import 'package:flutter/material.dart';

class FullScreenImageScreen extends StatelessWidget {
  final String imageBase64;

  const FullScreenImageScreen({
    super.key,
    required this.imageBase64,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      body: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 5,

          child: Image.memory(
            base64Decode(imageBase64),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}