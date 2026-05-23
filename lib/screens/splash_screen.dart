import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'main_screen.dart';

class SplashScreen
    extends StatelessWidget {

  const SplashScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    return AnimatedSplashScreen(
      splash: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          const Icon(
            Icons
                .account_balance_wallet,
            size: 100,
            color:
                Colors.white,
          ),

          const SizedBox(
              height: 20),

          const Text(
            "Smart Expense Tracker",
            style: TextStyle(
              fontSize: 26,
              color:
                  Colors.white,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
              height: 10),

          const Text(
            "Track Expenses Easily",
            style: TextStyle(
              color:
                  Colors.white70,
            ),
          ),
        ],
      ),

      nextScreen:
          const MainScreen(),

      splashIconSize:
          250,

      backgroundColor:
          Colors.green,

      duration: 2500,
    );
  }
}