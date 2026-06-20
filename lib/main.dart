import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:panda_app/birthday.dart';
import 'package:panda_app/core/assets.dart';
import 'package:panda_app/reasons.dart';
import 'package:panda_app/together.dart';
import 'package:panda_app/welcome.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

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
      debugShowCheckedModeBanner: false,
      title: 'Panda',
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
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.welcome),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: controller,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      WelcomeScreen(controller: controller),
                      TogetherScreen(controller: controller),
                      ReasonsScreen(controller: controller),
                      BirthdayScreen(),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 48),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SmoothPageIndicator(
                      controller: controller,
                      count: 4,
                      effect: const ScrollingDotsEffect(
                        dotWidth: 10,
                        dotHeight: 10,
                        spacing: 16,
                        dotColor: Color.fromARGB(255, 227, 228, 229),
                        activeDotColor: Color.fromARGB(255, 1, 170, 153),
                      ),
                      onDotClicked: (index) {
                        controller.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
