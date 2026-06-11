import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../auth/login_screen.dart';
import '../home/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  void checkLogin() {

    Timer(
      const Duration(seconds: 3),
      () {

        final user =
            FirebaseAuth.instance.currentUser;

        if (user != null) {

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const MainScreen(),
            ),
          );

        } else {

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const LoginScreen(),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.restaurant_menu,
              size: 100,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            Text(
              "Restaurant App",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(
                    fontWeight:
                        FontWeight.bold,
                  ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Delicious Food For You",
            ),
          ],
        ),
      ),
    );
  }
}

