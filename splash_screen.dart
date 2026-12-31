import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../utils/navigation.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) replace(context, const WelcomeScreen());
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: purple,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite, color: Colors.white, size: 52),
              const SizedBox(height: 12),
              const Text('Tabibak',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Your Health, Our Priority',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 34),
              Container(
                width: 170,
                height: 190,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.12),
                  borderRadius: BorderRadius.circular(90),
                ),
                child: const Icon(Icons.medical_services_outlined,
                    size: 100, color: Colors.white),
              ),
            ],
          ),
        ),
      );
}
