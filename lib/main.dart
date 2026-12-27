import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

bool firebaseReady = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    firebaseReady = true;
  } catch (error) {
    // Demo mode remains available until the developer configures Firebase.
    debugPrint('Firebase is not configured yet: $error');
  }
  runApp(const CineRecapApp());
}

class CineRecapApp extends StatelessWidget {
  const CineRecapApp({super.key});

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFE50914);
    return MaterialApp(
      title: 'CINE RECAP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B0F),
        colorScheme: const ColorScheme.dark(
          primary: red,
          secondary: Color(0xFFB3B3B3),
          surface: Color(0xFF18181F),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B0B0F),
          elevation: 0,
          centerTitle: false,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
