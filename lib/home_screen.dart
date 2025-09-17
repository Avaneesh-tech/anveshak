import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:myapp/capture_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Text('Welcome to the Gram Sevak App!'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final cameras = await availableCameras();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CaptureScreen(cameras: cameras),
            ),
          );
        },
        child: Icon(Icons.camera_alt),
      ),
    );
  }
}
