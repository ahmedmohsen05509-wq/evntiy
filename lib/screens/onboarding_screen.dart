import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/events_data.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import '../widgets/common.dart';
import 'auth_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pc = PageController();
  int _i = 0;
  static const _dur = Duration(milliseconds: 300);

  void _toAuth() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen()));
  void _next() => _i == 3 ? _toAuth() : _pc.nextPage(duration: _dur, curve: Curves.easeOut);

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
          child: Column(children: [
            Row(children: [
              SizedBox(width: 64, child: _i > 0 ? IconButton(onPressed: () => _pc.previousPage(duration: _dur, curve: Curves.easeOut), icon: const Icon(Icons.arrow_back_ios_new, size: 18)) : null),
              const Expanded(child: Center(child: Logo(size: 26))),
              SizedBox(width: 64, child: (_i > 0 && _i < 3) ? TextButton(onPressed: _toAuth, child: Text('Skip', style: TextStyle(color: p.pri))) : null),
            ]),
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: onboardingPages.length,
                onPageChanged: (v) => setState(() => _i = v),
                itemBuilder: (_, i) => _OnboardingPageView(i),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var k = 0; k < onboardingPages.length; k++)
                AnimatedContainer(
                  duration: _dur,
                  margin: const EdgeInsets.all(3),
                  height: 6,
                  width: k == _i ? 18 : 6,
                  decoration: BoxDecoration(color: k == _i ? p.pri : p.bd, borderRadius: BorderRadius.circular(3)),
                ),
            ]),
            const SizedBox(height: 14),
            PrimaryButton(label: _i == 0 ? 'Let’s start' : (_i == 3 ? 'Get started' : 'Next'), onPressed: _next),
          ]),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  final int index;
  const _OnboardingPageView(this.index);
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final page = onboardingPages[index];
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Illustration(asset: page.cat.illustration, height: 280),
        const SizedBox(height: 18),
        Text(page.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text(page.body, style: TextStyle(fontSize: 12, height: 1.7, color: p.mut)),
        if (index == 0) ...[
          const SizedBox(height: 14),
          ListenableBuilder(
            listenable: app,
            builder: (_, __) => Column(children: [
              SettingRow(
                label: 'Language',
                trailing: Row(children: [
                  for (final l in const ['English', 'Arabic'])
                    Padding(padding: const EdgeInsets.only(left: 6), child: CategoryChip(label: l, icon: Icons.language, selected: app.lang == l, onTap: () => app.setLang(l))),
                ]),
              ),
              SettingRow(
                label: 'Theme',
                onTap: () => app.setDark(!app.dark),
                trailing: Row(children: [
                  Icon(app.dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined, color: p.pri, size: 20),
                  Switch(value: app.dark, onChanged: app.setDark),
                ]),
              ),
            ]),
          ),
        ],
      ]),
    );
  }
}
