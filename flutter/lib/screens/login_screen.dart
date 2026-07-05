import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneController = TextEditingController();

  Future<void> submit() async {
    final auth = context.read<AuthProvider>();
    final ok = await auth.login(phoneController.text.trim());
    if (ok && mounted) {
      Navigator.pushNamed(context, '/pin');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(10)),
                    child: const Center(child: Text('OM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                  ),
                  const SizedBox(width: 10),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      children: [
                        TextSpan(text: 'Orange ', style: TextStyle(color: AppTheme.orange)),
                        TextSpan(text: 'Money', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text('Bienvenue sur OM PAY !', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Entrez votre numéro mobile pour vous connecter',
                  style: TextStyle(color: AppTheme.textMuted)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151517),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF333333)),
                    ),
                    child: const Text('🇸🇳 +221'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(hintText: 'Saisir mon numéro'),
                    ),
                  ),
                ],
              ),
              if (auth.error != null) ...[
                const SizedBox(height: 10),
                Text(auth.error!, style: const TextStyle(color: Colors.redAccent)),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: auth.loading ? null : submit,
                child: Text(auth.loading ? 'Vérification...' : 'Se connecter'),
              ),
              const Spacer(),
              const Center(
                child: Text('© Copyright - Orange Money Group, tous droits réservés',
                    style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
