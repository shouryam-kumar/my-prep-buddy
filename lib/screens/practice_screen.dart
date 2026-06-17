import 'package:flutter/material.dart';
import 'package:exam_prep_os/screens/topic_selection_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Directly render the redesigned TopicSelectionScreen to merge tabs cohesively
    return const TopicSelectionScreen();
  }
}
