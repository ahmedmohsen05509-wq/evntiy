import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../widgets/common.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Forget Password', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)), centerTitle: true, backgroundColor: Colors.transparent),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(children: [
            Illustration(asset: EventCategory.sport.illustration, height: 260),
            const SizedBox(height: 10),
            const AppField(hint: 'Enter your email', icon: Icons.email_outlined),
            const SizedBox(height: 8),
            PrimaryButton(label: 'Reset password', onPressed: () => Navigator.pop(context)),
          ]),
        ),
      );
}
