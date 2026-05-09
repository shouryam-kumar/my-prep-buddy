import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/router/app_router.dart';

void main() {
  runApp(const ExamPrepApp());
}

class ExamPrepApp extends StatelessWidget {
  const ExamPrepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Exam Prep OS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, 
      routerConfig: appRouter,
    );
  }
}
