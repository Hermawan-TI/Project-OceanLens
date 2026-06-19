import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/privacy_screen.dart';
import 'screens/terms_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'services/theme_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'firebase_options.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // splash native
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await ThemeController.load();

  print("Firebase connected!");

  runApp(const OceanLensApp());
  FlutterNativeSplash.remove();
}

class OceanLensApp extends StatelessWidget {
  const OceanLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, _, __) {
        return MaterialApp(
          title: 'OceanLens',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme,
          initialRoute: '/home',
          routes: {
            '/login': (_) => const LoginScreen(),
            '/home': (_) => const MainShell(),
            '/privacy': (_) => const PrivacyScreen(),
            '/terms': (_) => const TermsScreen(),
            '/forgot-password': (_) => const ForgotPasswordScreen(),
          },
        );
      },
    );
  }
}
