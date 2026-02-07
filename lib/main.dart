import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/user/on_bording/splash_screen.dart';
import 'package:groccery_app/user/services/firebase_options.dart';
import 'package:groccery_app/user/utils/app_color.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Set a default language for Firebase Auth to avoid null X-Firebase-Locale header
  FirebaseAuth.instance.setLanguageCode('en');

  // Activate Firebase App Check. Use the debug provider during development to
  // avoid the "No AppCheckProvider installed" warning. Replace with a
  // production provider (PlayIntegrity / SafetyNet / DeviceCheck) for release.
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
  );
  FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
);

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.mainTextColor,
      ),
      home: const SplashScreen()
    );
  }
}
