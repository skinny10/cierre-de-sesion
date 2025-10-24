import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/inactivity_provider.dart';
import 'widgets/activity_detector.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => InactivityProvider(),
      child: MaterialApp(
        title: 'Timer de Inactividad',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const AppWrapper(),
      ),
    );
  }
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<InactivityProvider>(
      builder: (context, provider, child) {
        // Envolver toda la app con ActivityDetector para detectar interacciones
        return ActivityDetector(
          child: provider.isAuthenticated 
            ? const HomeScreen() 
            : const LoginScreen(),
        );
      },
    );
  }
}