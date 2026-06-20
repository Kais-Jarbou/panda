import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:panda_app/components/reason_widget.dart';
import 'package:panda_app/core/constants.dart';

class ReasonsScreen extends StatelessWidget {
  const ReasonsScreen({super.key, required this.controller});

  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '25 Years,\nand 25 Reasons Why I Love You',
                style: GoogleFonts.fredoka(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Swipe through the moments, colors, and feelings that make our love so special.',
                style: GoogleFonts.fredoka(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 192, 193, 196),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: reasons.length + 1,
              itemBuilder: (context, index) {
                if (index == reasons.length) {
                  return ElevatedButton(
                    onPressed: () {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Next',
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                final reason = reasons[index];

                return ReasonWidget(reason: reason);
              },
            ),
          ),
        ],
      ),
    );
  }
}
