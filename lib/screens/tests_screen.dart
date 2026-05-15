import 'package:flutter/material.dart';
import 'package:exam_prep_os/screens/mock_test_screen.dart';

class TestsScreen extends StatelessWidget {
  const TestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Directly delegate to the high-fidelity Mock Simulation selection command center
    return const MockTestScreen();
  }
}
