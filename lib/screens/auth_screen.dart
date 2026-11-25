import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'forgot_screen.dart';
import 'home_screen.dart';

class AuthScreen extends StatelessWidget {
  final bool register;
  const AuthScreen({super.key, this.register = false});

  void _enter(BuildContext c) =>
      Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => const HomeScreen()), (_) => false);

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 30, 18, 20),
          child: Column(children: [
            const Logo(size: 30),
            const SizedBox(height: 24),
            Align(alignment: Alignment.centerLeft, child: Text(register ? 'Create your account' : 'Login to your account', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
            const SizedBox(height: 6),
            if (register) const AppField(hint: 'Enter your name', icon: Icons.person_outline),
            const AppField(hint: 'Enter your email', icon: Icons.email_outlined),
            const AppField(hint: 'Enter your password', icon: Icons.lock_outline, password: true),
            if (register)
              const AppField(hint: 'Confirm your password', icon: Icons.lock_outline, password: true)
            else
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotScreen())),
                  child: Text('Forget Password?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: p.pri)),
                ),
              ),
            const SizedBox(height: 10),
            PrimaryButton(label: register ? 'Sign up' : 'Login', onPressed: () => _enter(context)),
            const SizedBox(height: 14),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(register ? 'Already have an account? ' : 'Don’t have an account? ', style: TextStyle(fontSize: 12, color: p.mut)),
              GestureDetector(
                onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AuthScreen(register: !register))),
                child: Text(register ? 'Login' : 'Sign up', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: p.pri)),
              ),
            ]),
            const SizedBox(height: 14),
            Text('Or', style: TextStyle(fontSize: 12, color: p.mut)),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => _enter(context),
                style: OutlinedButton.styleFrom(backgroundColor: p.card, foregroundColor: p.txt, side: BorderSide(color: p.bd), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('G', style: TextStyle(color: Color(0xFF4285F4), fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(width: 8),
                  Text(register ? 'Sign up with Google' : 'Login with Google', style: const TextStyle(fontSize: 13)),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
