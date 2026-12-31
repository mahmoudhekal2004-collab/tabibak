import 'package:flutter/material.dart';
import 'screens/auth/splash_screen.dart';
import 'state/app_state.dart';
import 'utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppState.initialize();
  runApp(const TabibakApp());
}

class TabibakApp extends StatelessWidget {
  const TabibakApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Tabibak',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashScreen(),
      );
}
