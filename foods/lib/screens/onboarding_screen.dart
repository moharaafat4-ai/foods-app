import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: const Text("مرحبًا بك"),
        centerTitle: true,
        elevation: 0,
      ),
      body: IntroductionScreen(
        globalBackgroundColor: Colors.lightBlue[50],
        pages: [
          PageViewModel(
            title: "مرحبًا بك",
            body: "استمتع بأفضل الوصفات",
            image: Center(
              child: SizedBox(
                height: 300,
                child: Image.asset(
                  "assets/images/onboarding1.jpg",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          PageViewModel(
            title: "اكتشف",
            body: "تصفح وصفاتنا بسهولة",
            image: Center(
              child: SizedBox(
                height: 300,
                child: Image.asset(
                  "assets/images/onboarding2.jpg",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          PageViewModel(
            title: "ابدأ",
            body: "قم بالتسجيل أو تسجيل الدخول",
            image: Center(
              child: SizedBox(
                height: 300,
                child: Image.asset(
                  "assets/images/onboarding3.jpg",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
        onDone: () async {
          try {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setBool('seenOnboarding', true);
          } catch (e) {
            print("SharedPreferences error: $e");
          }
          Navigator.pushReplacementNamed(context, '/login');
        },
        showSkipButton: true,
        skip: const Text("تخطي", style: TextStyle(color: Colors.lightBlue)),
        next: const Icon(Icons.arrow_forward, color: Colors.lightBlue),
        done: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightBlue, // زر لبني
            foregroundColor: Colors.white,
          ),
          onPressed: () async {
            try {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setBool('seenOnboarding', true);
            } catch (e) {
              print("SharedPreferences error: $e");
            }
            Navigator.pushReplacementNamed(context, '/login');
          },
          child: const Text(
            "ابدأ",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        dotsDecorator: DotsDecorator(
          activeColor: Colors.lightBlue,
          color: Colors.grey,
          size: const Size.square(8.0),
          activeSize: const Size(16.0, 8.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
