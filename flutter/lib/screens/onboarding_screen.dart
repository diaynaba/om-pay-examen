import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int current = 0;

  final slides = const [
    {
      'title': 'Transférer de l\'argent',
      'text': 'Envoyez rapidement et en toute sécurité de l\'argent à un proche qui possède un compte Orange Money.'
    },
    {
      'title': 'Payer vos achats',
      'text': 'Réglez vos achats chez les marchands partenaires directement depuis votre téléphone.'
    },
    {
      'title': 'Suivez votre historique',
      'text': 'Consultez à tout moment le détail de toutes vos opérations.'
    },
  ];

  void next() {
    if (current < slides.length - 1) {
      setState(() => current++);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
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
              const Spacer(),
              Text(slides[current]['title']!,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.orange)),
              const SizedBox(height: 10),
              Text(slides[current]['text']!, style: const TextStyle(color: AppTheme.textMuted, fontSize: 15)),
              const SizedBox(height: 24),
              Row(
                children: List.generate(slides.length, (i) {
                  final active = i == current;
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: active ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? AppTheme.orange : Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: next,
                child: Text(current < slides.length - 1 ? 'Suivant' : 'Commencer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
