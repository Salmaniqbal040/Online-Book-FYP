import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_home_screen/admin_home_screen.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_order_history/admin_order_history.dart';
import 'package:online_book_shop_fyp/screens/cart_screen/cart_screen.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/screens/signup_screen/signup_screen.dart';
import 'package:online_book_shop_fyp/screens/splash_screen/splash_screen.dart';

import 'package:online_book_shop_fyp/screens/test4.dart';
import 'package:online_book_shop_fyp/utils/user_controller.dart';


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
  Stripe.publishableKey = 'pk_test_51SztKXFxbrjuQKEh19glbNS9t9jhJjHZnnIWvFZrxC3PKnsQ4KYi2Ez04OfWUshyAyeGdyNuP2lukOwzw778vKYf00kY74VfZ2';
 await Stripe.instance.applySettings();
  Get.put(AuthController(), permanent: true);
  Get.put(UserController());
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
        home: SplashScreen(),
      ),
    );
  }
}
