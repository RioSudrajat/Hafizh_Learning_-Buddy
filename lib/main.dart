import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// PERHATIKAN: Ada tambahan 'h' di kata 'hafizh' biar sesuai nama project kamu
import 'package:hafizh_learning_buddy/screens/setup_screen.dart';
import 'package:hafizh_learning_buddy/screens/simulation_screen.dart';
// import 'package:hafizh_learning_buddy/screens/result_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const HafizApp());
}

class HafizApp extends StatelessWidget {
  const HafizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hafiz Learning Buddy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SetupScreen(),
        '/simulation': (context) => const SimulationScreen(),
      },
    );
  }
}
