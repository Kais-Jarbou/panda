import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({super.key});

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> {
  TextStyle style() => GoogleFonts.fredoka(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  late final widgets = [
    Text(
      'وبعد عندي ألف صورة نتصورها سوا.',
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      style: style(),
    ),
    Text(
      'وبعد عندي ألف ذكرى بدي نعيشها سوا.',
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      style: style(),
    ),
    Text(
      'وألف عيد ميلاد بدي عيّدك فيه 🤍.',
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      style: style(),
    ),
    ElevatedButton(
      onPressed: () => _openDialog(),
      child: SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'بحبك ❤️',
              textDirection: TextDirection.rtl,
              style: GoogleFonts.fredoka(fontSize: 18, color: Colors.black),
            ),
          ),
        ),
      ),
    ),
  ];

  late List<bool> _visible;

  @override
  void initState() {
    super.initState();
    _visible = List.filled(widgets.length, false);
    for (var i = 0; i < widgets.length; i++) {
      Future.delayed(Duration(milliseconds: 2000 * (i + 1)), () {
        if (!mounted) return;
        setState(() => _visible[i] = true);
      });
    }
  }

  void _openDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Lottie.asset(
              'assets/lotties/happy_birthday.json',
              fit: BoxFit.fill,
              repeat: false,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 100),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(widgets.length, (i) {
          final child = widgets[i];
          return AnimatedSlide(
            duration: const Duration(milliseconds: 400),
            offset: _visible[i] ? Offset.zero : const Offset(0, 0.12),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: _visible[i] ? 1.0 : 0.0,
              child: child,
            ),
          );
        }),
      ),
    );
  }
}
