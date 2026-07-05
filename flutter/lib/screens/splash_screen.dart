import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: AppTheme.orange,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Text('OM', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
                children: [
                  TextSpan(text: 'Orange ', style: TextStyle(color: AppTheme.orange)),
                  TextSpan(text: 'Money', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 6),
            const Text('OM PAY', style: TextStyle(color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }
}
