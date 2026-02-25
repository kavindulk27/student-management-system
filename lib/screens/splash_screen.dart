// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_m_system/auth/auth.dart';


// ignore: camel_case_types
class splash_page extends StatefulWidget {
  const splash_page({super.key});

  @override
  State<splash_page> createState() => _splash_pageState();
}

// ignore: camel_case_types
class _splash_pageState extends State<splash_page> {
  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 8), () {
      Get.to(AuthPage());
      });
    return SafeArea(
      child: Scaffold(
        
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/bg.png"),fit: BoxFit.cover),
          ),
          
          child: Center(
            child: Text("GALLE HNDIT",
            style: TextStyle(
              color: Colors.amber,
              fontSize: 50,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              height: 12,
              
            ),
            ),
          ),
        ),
      ),
    );
  }
} 