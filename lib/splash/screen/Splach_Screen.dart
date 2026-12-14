import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:sesion_eleven_evently/moduls/start/screen/start_screen.dart';
import 'package:sesion_eleven_evently/moduls/theme/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightBG,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FadeInUp(
                duration: Duration(seconds: 3),
                onFinish: ((direction) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return StartScreen();
                      },
                    ),
                  );
                }),
                child: Center(
                  child: Image.asset(
                    "assats/images/0a9542fe617599971b792e7c348f2828056e822a.png",
                    width: 309,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 64),
              child: FadeInUpBig(
                child: Center(
                  child: Image.asset("assats/images/Logo.png", width: 214),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
