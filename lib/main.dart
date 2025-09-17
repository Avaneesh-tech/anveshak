import 'package:flutter/material.dart';
import 'package:myapp/splash_screen.dart';
import 'package:myapp/sync_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SyncService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gram Sevak App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(),
    );
  }
}
