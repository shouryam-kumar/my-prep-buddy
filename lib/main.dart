import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/services/notification_service.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/services/app_startup.dart';
import 'package:exam_prep_os/services/feedback_service.dart';
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Lexend ships with the app (assets/google_fonts); list its licence.
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/google_fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Lexend'], license);
  });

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

  // The rest starts with the first frame: the splash plays while it runs and
  // waits for it before leaving (AppStartup.ready).
  final supabaseService = SupabaseService();
  final notificationService = NotificationService();
  final focusService = FocusService();
  final streakService = StreakService();
  AppStartup.ready = Future.wait([
    supabaseService.init(),
    notificationService.initialize(),
    focusService.init(),
    streakService.loadCached(),
  ]).catchError((Object e) {
    debugPrint('Startup: $e');
    return const <void>[];
  });
  // Feedback sounds load in the background; nothing waits for them.
  FeedbackService.instance.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<SupabaseService>.value(value: supabaseService),
        ChangeNotifierProvider<ThemeController>(create: (_) => ThemeController()),
        ChangeNotifierProvider<NotificationService>.value(value: notificationService),
        ChangeNotifierProvider<FocusService>.value(value: focusService),
        ChangeNotifierProvider<StreakService>.value(value: streakService),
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
      title: 'Medha',
      debugShowCheckedModeBanner: false,
      theme: buildPrepTheme(brightness: Brightness.light),
      darkTheme: buildPrepTheme(brightness: Brightness.dark),
      themeMode: themeController.themeMode,
      routerConfig: appRouter,
      // Status bar icons follow the theme (dark icons on the white light theme).
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: prepOverlayStyle(Theme.of(context).brightness),
        child: child!,
      ),
    );
  }
}

