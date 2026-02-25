// ignore_for_file: unused_label, unused_import, unnecessary_import, deprecated_member_use

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:flutter_web_plugins/url_strategy.dart' as launcher;
import 'package:student_m_system/screens/exam_screen.dart';
import 'package:student_m_system/screens/pdf_screen.dart';
import 'package:student_m_system/screens/qr_scanner.dart';
import 'package:student_m_system/screens/results_sceen.dart';
import 'package:student_m_system/screens/time_table.dart';
import 'package:url_launcher/url_launcher.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  //sign user out
  void signOut() {
    FirebaseAuth.instance.signOut();
  }
  @override
  Widget build(BuildContext context) {
    var scaffold = Scaffold(
      

      body: SafeArea(
        child:SingleChildScrollView(
          child: Material(
            
            color: Colors.white,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Stack(
                children: [Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 3,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          HexColor("CB2B93"),
                          HexColor("9546C4"),
                          HexColor("5E61F4"),
                        ]),
                        borderRadius: BorderRadius.only(bottomRight: Radius.circular(65)),
                      ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [                     
                            InkWell(
                              onTap: () {},
                              child: Icon(
                                Icons.sort,
                                color: Colors.white,
                                size: 40,
                                ),
                            ),
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.white,
                              image: DecorationImage(image: 
                              AssetImage(
                                "assets/images/profile.png",
                              ),
                              fit: BoxFit.cover,
                              
          
                               ),
                            ),
                            ),  
                          ],
                        ),
                        SizedBox(height: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Member",
                              style: TextStyle(
                                fontSize:25,
                                color: Colors.white,
                                fontWeight: FontWeight.w500, 
                              ),
                          ),
                          SizedBox(height: 1),
                          Text(
                              "Last Update: 18 Mar 2024",
                              style: TextStyle(
                                fontSize:16,
                                color: Colors.white,
                                letterSpacing: 1, 
                              ),
                          ),
          
                          ],
                        ),
                        SizedBox(height: 10),
                        Container(
                          margin: EdgeInsets.all(8.0),
                          width: MediaQuery.of(context).size.width /1.2 ,
                          height: 35,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child:TextFormField(
                            decoration: InputDecoration(                       
                                border: InputBorder.none,
                                hintText: "Search here..",
                                hintStyle: TextStyle(
                                  color: Colors.black.withOpacity(0.5),
                                  fontSize: 15,
                                ),
                                prefixIcon: Icon(Icons.search,size: 25,),
                              ),
                            ),
                          ),
                      ],
                    ),  
                    )
                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height /1.5,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                          HexColor("CB2B93"),
                          HexColor("9546C4"),
                          HexColor("5E61F4"),
                        ]),
                    ), 
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height /1.5,
                    padding: EdgeInsets.only(top:40,bottom: 30 ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(70),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 20, left: 15, right: 15),
                      child: Column(
                        children: [
                          Row(
                            children:[
                              SizedBox(width: 15),
                              //attendance
                              Container( 
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(15),
                               color: Color.fromARGB(255, 220, 220, 228),
                               image: DecorationImage(image: 
                                AssetImage(
                                "assets/images/attendance.png",
                              ),
                               fit: BoxFit.cover,
                               ),
                            ),
                            child: Center(
                              child: Text(
                                      'Attendance',
                                      style: TextStyle(
                                      color: Color.fromARGB(161, 10, 10, 10),
                                      fontSize: 18,
                                      ),
                                  ),
                            ),
                            ), 
          
                            SizedBox(width: 20),
          
                            //exam
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return exam_screen();
                                    },
                                  ),
                                );
                              },
                              child: Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(15),
                                 color: Color.fromARGB(255, 220, 220, 228),
                                 image: DecorationImage(image:
                                  AssetImage(
                                  "assets/images/exam.png",
                                ),
                                 fit: BoxFit.cover,
                                 ),
                              ),
                              child: Center(
                                child: Text(
                                        'Exam',
                                        style: TextStyle(
                                        color: Color.fromARGB(161, 10, 10, 10),
                                        fontSize: 18,
                                        ),
                                    ),
                              ),
                              ),
                            ),
          
                            SizedBox(width: 20),
          
                            //time table
                         GestureDetector(
                           onTap: () {
                             Navigator.push(
                               context,
                               MaterialPageRoute(
                                 builder: (context) {
                                   return DetailScreen();
                                 },
                               ),
                             );
                           },
                              child: Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(15),
                                 color: Color.fromARGB(255, 220, 220, 228),
                                 image: DecorationImage(image:
                                  AssetImage(
                                  "assets/images/calendar.png",
                                ),
                                 fit: BoxFit.cover,
                                 ),
                              ),
                              child: Center(
                                child: Text(
                                        'Time Table',
                                        style: TextStyle(
                                        color: Color.fromARGB(161, 10, 10, 10),
                                        fontSize: 18,
                                        ),
                                    ),
                              ),
                              ),
                            ),
                          ],
                          ),
          
                          SizedBox(height: 25),
                          
                          Row(
                            children: [
                              SizedBox(width: 0),

                              //library
                              GestureDetector(
                                  child: TextButton(
                                    onPressed: launchURL_library,
                                    child: Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color:
                                            Color.fromARGB(255, 220, 220, 228),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/images/library.png",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Library',
                                          style: TextStyle(
                                            color:
                                                Color.fromARGB(161, 10, 10, 10),
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
          
                            SizedBox(width: 0),
          
                            //activity
                            
                                GestureDetector(
                                  child: TextButton(
                                    onPressed: launchURL_web,
                                    child: Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color:
                                            Color.fromARGB(255, 220, 220, 228),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/images/activity.png",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Activity',
                                          style: TextStyle(
                                            color:
                                                Color.fromARGB(161, 10, 10, 10),
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(width: 8),
          
                            //results
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return result_screen();
                                        },
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 100,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color.fromARGB(255, 220, 220, 228),
                                      image: DecorationImage(
                                        image: AssetImage(
                                          "assets/images/leave_apply.png",
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Results',
                                        style: TextStyle(
                                          color:
                                              Color.fromARGB(161, 10, 10, 10),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                            ],
                          ),
                          SizedBox(height:25),
          
                          Row(
                            children: [
                              SizedBox(width: 12),
          
                              //qr code 
                              GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return qr_scanner();
                                        },
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 30),
                                    height: 100,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color.fromARGB(255, 220, 220, 228),
                                      image: DecorationImage(
                                        image: AssetImage(
                                          "assets/images/qr.png",
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'My QR',
                                        style: TextStyle(
                                          color:
                                              Color.fromARGB(161, 10, 10, 10),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(width: 10),
          
                            //class room
                            GestureDetector(
                                  child: TextButton(
                                    onPressed: launchURL_lms,
                                    child: Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color:
                                            Color.fromARGB(255, 220, 220, 228),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/images/classroom.png",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Classroom',
                                          style: TextStyle(
                                            color:
                                                Color.fromARGB(161, 10, 10, 10),
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            SizedBox(width: 10),
          
                            //exit bar
                          GestureDetector(
                            
                            child:  Container(
                              height: 100,
                              width: 100,
                              child:  IconButton(onPressed:signOut,
                               icon: const Icon(Icons.logout,size: 50,),
                               ),
                              decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(15),
                               color: Color.fromARGB(255, 220, 220, 228),
                               
                            ),
                            
                            ),
                          ),
                            ],
                          ),
                        ],
                        
                      ),
                      ),
                  ),
                ),
                ],
              ),
            ),
              
            
          ),
        ),
      ),
    );
    return  scaffold;
  }

  //url connecting 
  void launchURL_lms() async {
    const url = 'https://www.lms.sliate.ac.lk';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void launchURL_web() async {
    const url = 'http://www.sliate.ac.lk';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void launchURL_library() async {
    const url = 'http://library.sliate.ac.lk';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}




/*child:AppBar(
        title: const Text("Home"),
        actions: [
          //sign out button
          IconButton(onPressed:signOut,
           icon: const Icon(Icons.logout),
           ),
        ],
      ),*/