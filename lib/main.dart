import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/login_screen/login_screen.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_controller.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: 'https://nlsfshbfdbubfewsbepo.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5sc2ZzaGJmZGJ1YmZld3NiZXBvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY1NTU4MjYsImV4cCI6MjA4MjEzMTgyNn0.bErTTEz-sOS2X1V-CTqaBxOGYTvm9dbtQ0L1aIwiCQs',
  );
  Get.put(AuthController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
