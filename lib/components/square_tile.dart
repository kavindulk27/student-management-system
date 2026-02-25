// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class squareTile extends StatelessWidget {
  final String imagePath;
  const squareTile({
    super.key,
    required this.imagePath,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(16),
        color: const Color.fromARGB(167, 238, 238, 238),
      ),
      child: Image.asset(
        imagePath,
        height: 40,
      ),
    );
  }
}