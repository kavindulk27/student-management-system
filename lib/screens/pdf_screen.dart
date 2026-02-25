import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PDFScreen(),
    );
  }
}

class PDFScreen extends StatefulWidget {
  @override
  _PDFScreenState createState() => _PDFScreenState();
}

class _PDFScreenState extends State<PDFScreen> {
  String pdfUrl = 'https://firebasestorage.googleapis.com/v0/b/studentmsystem-ff331.appspot.com/o/1st%20Year%2Floops.pdf?alt=media&token=fe0aa60c-f850-4be4-a8eb-55d94942b7bb';
  late Future<String> filePath;

  @override
  void initState() {
    super.initState();
    filePath = downloadFile(pdfUrl);
  }
  

  Future<String> downloadFile(String url) async {
    try {
      final ref = FirebaseStorage.instance.refFromURL(url);
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/temp.pdf');

      await ref.writeToFile(tempFile);

      return tempFile.path;
    } catch (e) {
      print('Error downloading file: $e');
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PDF View')),
      body: FutureBuilder<String>(
        future: filePath,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData) {
              return PDFView(
                filePath: snapshot.data!,
              );
            } else {
              return Center(child: Text('Error loading PDF'));
            }
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}





