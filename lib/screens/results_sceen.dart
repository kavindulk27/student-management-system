// ignore_for_file: unused_import, unnecessary_import

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';

class result_screen extends StatelessWidget {
  const result_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          
          title: Text('Results ATI Galle..'),
          shadowColor: Color.fromARGB(0, 47, 33, 33),
          bottom: TabBar(
            tabs: [
              Tab(text: "1st Year"),
              Tab(text: "2nd Year"),
              Tab(text: "Repeat Exams"),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                HexColor("CB2B93"),
                HexColor("9546C4"),
                HexColor("5E61F4"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}