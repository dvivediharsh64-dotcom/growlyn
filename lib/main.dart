import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/drawer/profilepage.dart';
import 'screens/homescreen/addhabitpage.dart' as addhabit;
import 'screens/homescreen/myhabit.dart';
import 'screens/homescreen/progress_page.dart';

import 'screens/homescreen/analytics_page.dart' as analytics;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Supabase.initialize(
    url: 'https://ocnaihzyfweakucphrzz.supabase.co/rest/v1/',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNqa2pva3djdXRtaW9qZHhxYXFmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDk2NzY1MjcsImV4cCI6MjA2NTI1MjUyN30.8RGRmoKXlgYjepg9EhocsHuE1lCRy0zaQQ3ifgq5tPA',
  );

  runApp(const GrowlynApp());
}

class GrowlynApp extends StatelessWidget {
  const GrowlynApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Growlyn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      
      home: const AuthWrapper(),
      routes: {
        '/profilePage': (_) => const ProfilePage(),
        '/dailyGrowthPage': (_) => const Placeholder(),
        '/userHabitsPage': (_) => const Placeholder(),
        '/AnalyticsPage': (_) => const analytics.AnalyticsPage(),
        '/chatbotPage': (_) => const Placeholder(),
        '/focusTimer': (_) => const Placeholder(),
        '/meditationGuide': (_) => const Placeholder(),
        '/stopWatch': (_) => const Placeholder(),
        '/taskList': (_) => const Placeholder(),
        '/calendar': (_) => const Placeholder(),
        '/journalBuddy': (_) => const Placeholder(),
        '/aboutUs': (_) => const Placeholder(),
        '/contactUs': (_) => const Placeholder(),
        '/AddHabitPage': (_) => const addhabit.AddHabitPage(),
        '/MyHabitsPage': (_) => const MyHabitsPage(),
        '/ProgressPage': (_) => const ProgressPage(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    
    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }
        
        final session = supabase.auth.currentSession;
        if (session != null) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
