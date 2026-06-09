import 'package:flutter/material.dart';
import 'package:exam_prep_os/screens/mock_test_screen.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class TestsScreen extends StatelessWidget {
  const TestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: DesignSystem.background,
        appBar: AppBar(
          title: Text('Simulation Engine', style: DesignSystem.interFont.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: DesignSystem.primary,
            labelColor: DesignSystem.primary,
            unselectedLabelColor: Colors.white54,
            tabs: [
              Tab(text: 'Official Patterns'),
              Tab(text: 'Custom Sprints'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            OfficialPatternsTab(),
            CustomEngineTab(),
          ],
        ),
      ),
    );
  }
}
