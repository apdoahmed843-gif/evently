import 'package:flutter/material.dart';
import 'package:sesion_eleven_evently/moduls/LogIn_Screen/Screen/Log_In_Screen.dart';
import '../../theme/app_colors.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightBG,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assats/images/0a9542fe617599971b792e7c348f2828056e822a.png",
                    width: 142,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: Appcolors.lightBrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 0),
            Center(
              child: Image.asset(
                "assats/images/illustraion4.png",
                width: 343,
                height: 300,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Image.asset(
                "assats/images/caption4.png",
                width: 343,
                height: 230,
              ),
            ),
            const SizedBox(height: 13),
            Material(
              color: Appcolors.lightBrimary,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LogInScreen()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 9,
                    bottom: 9,
                    left: 130,
                    right: 130,
                  ),
                  child: Text(
                    "Next",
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
