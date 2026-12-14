import 'package:flutter/material.dart';
import 'package:sesion_eleven_evently/moduls/onBording_Screens/Screens/screen1.dart';
import 'package:sesion_eleven_evently/moduls/start/widgets/Selected_widget.dart';
import 'package:sesion_eleven_evently/moduls/theme/app_colors.dart';
import 'package:sesion_eleven_evently/moduls/theme/app_colors.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightBG,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              "assats/images/0a9542fe617599971b792e7c348f2828056e822a.png",
              width: 142,
            ),
            SizedBox(width: 24),
            Center(
              child: Image.asset(
                "assats/images/being-creative.png",
                width: 343,
              ),
            ),
            SizedBox(width: 24),
            Center(child: Image.asset("assats/images/Caption1.png", width: 343)),

            SizedBox(width: 16),

            Row(
              children: [
                Expanded(
                  child: Text(
                    "Language",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Appcolors.lightBrimary,
                    ),
                  ),
                ),
                SelectedWidget(text: "English"),
                SizedBox(width: 8),
                SelectedWidget(text: "Arabic", isSelected: false),
              ],
            ),

            SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Text(
                    "Theme",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Appcolors.lightBrimary,
                    ),
                  ),
                ),
                SelectedWidget(
                  icons: "assats/icons/sun.png",
                  isSelected: false,
                ),
                SizedBox(width: 8),
                SelectedWidget(
                  icons: "assats/icons/moon.png",
                  isSelected: true,
                ),
              ],
            ),

            const SizedBox(height: 20),

            Material(
              color: Appcolors.lightBrimary,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const OnboardingView()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 9,
                    bottom: 9,
                    left: 100,
                    right: 100,
                  ),
                  child: Text(
                    "Let’s start",
                    style: TextStyle(
                      color: Appcolors.lightBG,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
