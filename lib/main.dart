import 'package:flutter/material.dart';
import 'package:panda_app/welcome.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final controller = PageController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            elevation: 0,
          ),
        ),
      ),
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              PageView(
                controller: controller,
                physics: const NeverScrollableScrollPhysics(),
                children: [WelcomeScreen(controller: controller)],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 48),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SmoothPageIndicator(
                    controller: controller,
                    count: 4,
                    effect: const ScrollingDotsEffect(
                      activeDotColor: Colors.teal,
                    ),
                    onDotClicked: (index) {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
