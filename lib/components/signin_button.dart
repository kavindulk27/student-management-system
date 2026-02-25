// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class signin_button extends StatelessWidget {
  final Function()? onTap;

  const signin_button({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child:Container(
       padding: const EdgeInsets.all(25),
       margin: const EdgeInsets.symmetric(horizontal: 25),
       decoration: BoxDecoration(
         color: const Color.fromARGB(157, 212, 220, 226),
         borderRadius: BorderRadius.circular(8),
        ),
       child: const Center(
         child: Text(
           "Sign In",
           style: TextStyle(
             color: Colors.white,
             fontWeight: FontWeight.bold,
             fontSize: 16,
            ),
         ),
       ),
      ),
    );
  }
}