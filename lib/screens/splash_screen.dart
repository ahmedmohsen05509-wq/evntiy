import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Column(children: [
          const Spacer(),
          const Logo(size: 44),
          const Spacer(),
          Padding(padding: const EdgeInsets.all(20), child: Text('Supervised by Mohamed Nabil', style: TextStyle(fontSize: 12, color: context.pal.mut))),
        ]),
      );
}
