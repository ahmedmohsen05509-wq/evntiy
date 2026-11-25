import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 30});
  @override
  Widget build(BuildContext context) => Text('EVENTLY',
      style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, fontStyle: FontStyle.italic, color: context.pal.pri, letterSpacing: -1.5));
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton({super.key, required this.label, required this.onPressed});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(backgroundColor: context.pal.pri, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      );
}

class AppField extends StatefulWidget {
  final String hint;
  final IconData? icon;
  final bool password;
  final int lines;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  const AppField({super.key, required this.hint, this.icon, this.password = false, this.lines = 1, this.controller, this.onChanged});
  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  bool _hide = true;
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    OutlineInputBorder border(Color c) => OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        obscureText: widget.password && _hide,
        minLines: widget.lines,
        maxLines: widget.password ? 1 : widget.lines,
        style: TextStyle(fontSize: 13, color: p.txt),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(fontSize: 13, color: p.mut),
          filled: true,
          fillColor: p.card,
          prefixIcon: widget.icon == null ? null : Icon(widget.icon, color: p.mut, size: 20),
          suffixIcon: widget.password
              ? IconButton(onPressed: () => setState(() => _hide = !_hide), icon: Icon(_hide ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: p.mut, size: 20))
              : null,
          enabledBorder: border(p.bd),
          focusedBorder: border(p.pri),
        ),
      ),
    );
  }
}

class SettingRow extends StatelessWidget {
  final String label;
  final Widget trailing;
  final VoidCallback? onTap;
  final Color? color;
  const SettingRow({super.key, required this.label, required this.trailing, this.onTap, this.color});
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Material(
        color: p.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: p.bd)),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(label, style: TextStyle(fontSize: 13, color: color ?? p.txt)),
              trailing,
            ]),
          ),
        ),
      ),
    );
  }
}

class Illustration extends StatelessWidget {
  final String asset;
  final double height;
  const Illustration({super.key, required this.asset, this.height = 300});
  @override
  Widget build(BuildContext context) => Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(color: context.pal.chip, borderRadius: BorderRadius.circular(20)),
        child: Center(child: Image.asset(asset, height: height * 0.92, fit: BoxFit.contain)),
      );
}
