import 'package:panda_app/models/reason_item.dart';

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
