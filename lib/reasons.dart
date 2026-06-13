import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReasonItem {
  final String title;
  final String description;
  final String imageUrl;

  ReasonItem({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

class ReasonsScreen extends StatelessWidget {
  ReasonsScreen({super.key});

  final List<ReasonItem> reasons = List.generate(25, (index) {
    final reasonTexts = [
      'Your smile lights up every room.',
      'You make ordinary days feel magical.',
      'Your kindness inspires me every day.',
      'You listen when I need to be heard.',
      'Your laugh is my favorite sound.',
      'You believe in me even when I doubt myself.',
      'Your hugs make everything feel safe.',
      'You celebrate my smallest victories.',
      'You bring out the best in me.',
      'Your creativity sparks our adventures.',
      'You are patient when life gets messy.',
      'You encourage me to chase my dreams.',
      'Your honesty keeps us grounded.',
      'You make our home feel warm and cozy.',
      'You turn challenges into shared growth.',
      'Your care for others shows your beautiful heart.',
      'You remember the details that matter.',
      'You make me laugh without even trying.',
      'Your presence makes every place better.',
      'You support me through every season.',
      'You are the calm in my chaos.',
      'You make time for the things that matter.',
      'Your courage gives me strength.',
      'You love me the way I need to be loved.',
      'You are my favorite story and my favorite adventure.',
    ];

    return ReasonItem(
      title: 'Reason ${index + 1}',
      description: reasonTexts[index],
      imageUrl: 'https://picsum.photos/seed/panda${index + 1}/500/360',
    );
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFBFF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '25 Reasons Why I Love You',
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1A1F2B),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Swipe through the moments, colors, and feelings that make our love so special.',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: const Color(0xFF5F677C),
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F9FF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.favorite,
                      color: Color(0xFFE86E8C),
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                itemCount: reasons.length,
                itemBuilder: (context, index) {
                  final reason = reasons[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Material(
                      elevation: 8,
                      shadowColor: Colors.black.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(24),
                              ),
                              child: SizedBox(
                                height: 180,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.network(
                                      reason.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey.shade200,
                                              child: const Icon(
                                                Icons.image_not_supported,
                                                color: Colors.grey,
                                                size: 64,
                                              ),
                                            );
                                          },
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.black.withOpacity(0.05),
                                            Colors.black.withOpacity(0.35),
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 16,
                                      top: 16,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.85),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Text(
                                          reason.title,
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            color: const Color(0xFF1A1F2B),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                              child: Text(
                                reason.description,
                                style: GoogleFonts.openSans(
                                  fontSize: 16,
                                  color: const Color(0xFF2F3542),
                                  height: 1.5,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 20,
                                right: 20,
                                bottom: 20,
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.favorite,
                                    color: Color(0xFFE86E8C),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Made for you',
                                    style: GoogleFonts.openSans(
                                      fontSize: 13,
                                      color: const Color(0xFF7E8494),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
