import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DetailScreen(),
    );
  }
}

class DetailScreen extends StatefulWidget {
  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Time Table'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: '1st Year'),
            Tab(text: '2nd Year'),
            Tab(text: 'Exams'),
            Tab(text: 'Lecture Panel'),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab 1:
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      ListTile(
                        title: Text('1st Semester'),
                        subtitle: Text('1.pdf'),
                      ),
                      ListTile(
                        title: Text('2nd Semester'),
                        subtitle: Text('2.pdf'),
                      ),
                    ],
                  ),
                ),
                // Tab 2:
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      ListTile(
                        title: Text('1st Semester'),
                        subtitle: Text('2.1.pdf'),
                      ),
                      ListTile(
                        title: Text('2nd Semester'),
                        subtitle: Text('2.2.pdf'),
                      ),
                    ],
                  ),
                ),

                // Tab 3
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      ListTile(
                        title: Text('1st Semester'),
                        subtitle: Text('1.1.pdf'),
                      ),
                      ListTile(
                        title: Text('2nd Semester'),
                        subtitle: Text('1.2.pdf'),
                      ),
                      ListTile(
                        title: Text('3rd Semester'),
                        subtitle: Text('2.1.pdf'),
                      ),
                      ListTile(
                        title: Text('4th Semester'),
                        subtitle: Text('2.2.pdf'),
                      ),
                    ],
                  ),
                ),
                // Tab 4:
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      ListTile(
                        leading: Icon(Icons.person),
                        title: Text('Mr. Thamara Waidyarathne'),
                        subtitle: Text('senior Lecturer & Head of department'),
                      ),
                      ListTile(
                        leading: Icon(Icons.person),
                        title: Text('Mrs. Priyangika Aththanayake'),
                        subtitle: Text('Senior Lecturer'),
                      ),
                      ListTile(
                        leading: Icon(Icons.person),
                        title: Text('Mrs. Jeewani Chandima'),
                        subtitle: Text('Senior Lecturer'),
                      ),
                      ListTile(
                        leading: Icon(Icons.person),
                        title: Text('Mr. Chamal Samarasekara'),
                        subtitle: Text('Assistant Lecturer'),
                      ),
                      // Add more reviews as needed
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

