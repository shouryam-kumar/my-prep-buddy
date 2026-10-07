import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/services/notification_service.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  try {
    // Only public values are bundled; secrets live in Supabase function secrets.
    await dotenv.load(fileName: ".env.public");
  } catch (e) {
    debugPrint("Warning: .env.public file not found. Falling back to default values.");
  }

  // Initialize Supabase using environment variables
  await Supabase.initialize(
    url: dotenv.get('SUPABASE_URL', fallback: 'YOUR_SUPABASE_URL'),
    anonKey: dotenv.get('SUPABASE_ANON_KEY', fallback: 'YOUR_SUPABASE_ANON_KEY'),
  );

  final supabaseService = SupabaseService();
  await supabaseService.init();

  final notificationService = NotificationService();
  await notificationService.initialize();

  final focusService = FocusService();
  await focusService.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<SupabaseService>.value(value: supabaseService),
        ChangeNotifierProvider<ThemeController>(create: (_) => ThemeController()),
        ChangeNotifierProvider<NotificationService>.value(value: notificationService),
        ChangeNotifierProvider<FocusService>.value(value: focusService),
      ],
      child: const ExamPrepApp(),
    ),
  );
}

class ExamPrepApp extends StatelessWidget {
  const ExamPrepApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);
    return MaterialApp.router(
      title: 'Exam Prep OS',
      debugShowCheckedModeBanner: false,
      theme: buildPrepTheme(brightness: Brightness.light, accent: themeController.accent),
      darkTheme: buildPrepTheme(brightness: Brightness.dark, accent: themeController.accent),
      themeMode: themeController.themeMode,
      routerConfig: appRouter,
    );
  }
}

