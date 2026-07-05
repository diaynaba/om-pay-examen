import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/auth_provider.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  String pin = '';
  final keys = ['2', '4', '8', '7', '3', '0', '6', '5', '1', '9', 'del', 'ok'];

  Future<void> press(String key) async {
    final auth = context.read<AuthProvider>();
    if (key == 'del') {
      setState(() => pin = pin.isNotEmpty ? pin.substring(0, pin.length - 1) : pin);
      return;
    }
    if (key == 'ok') {
      await submit();
      return;
    }
    if (pin.length < 4) {
      setState(() => pin += key);
      if (pin.length == 4) await submit();
    }
  }

  Future<void> submit() async {
    final auth = context.read<AuthProvider>();
    final ok = await auth.verifyPin(pin);
    if (ok && mounted) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      setState(() => pin = '');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final filled = pin.length > i;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled ? AppTheme.orange : Colors.grey.shade300,
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text('Veuillez saisir votre code secret Orange Money !',
                  textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textMuted)),
            ),
            if (auth.error != null) ...[
              const SizedBox(height: 10),
              Text(auth.error!, style: const TextStyle(color: Colors.redAccent)),
            ],
            const SizedBox(height: 30),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: keys.map((k) {
                final isAction = k == 'del' || k == 'ok';
                return GestureDetector(
                  onTap: () => press(k),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isAction ? AppTheme.orange : Colors.grey.shade300,
                    ),
                    child: Center(
                      child: k == 'del'
                          ? const Icon(Icons.backspace, color: Colors.white)
                          : k == 'ok'
                              ? const Icon(Icons.check, color: Colors.white)
                              : Text(k, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        ),
      ),
    );
  }
}
