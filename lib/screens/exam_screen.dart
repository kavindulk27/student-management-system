import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class exam_screen extends StatelessWidget {
  const exam_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(

          title: Text('Assignments You can do ..'),
          shadowColor: Color.fromARGB(0, 47, 33, 33),
          bottom: TabBar(
            tabs: [
              Tab(text: "1st Year"),
              Tab(text: "2nd Year"),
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
