import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/auth_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = true;
  bool scanner = true;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres'), backgroundColor: AppTheme.background),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(radius: 35, child: Icon(Icons.person, size: 32)),
            const SizedBox(height: 10),
            Text(user?.fullname ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(user?.phone ?? '', style: const TextStyle(color: AppTheme.textMuted)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Sombre'),
                    value: darkMode,
                    activeColor: AppTheme.orange,
                    onChanged: (v) => setState(() => darkMode = v),
                  ),
                  SwitchListTile(
                    title: const Text('Scanner'),
                    value: scanner,
                    activeColor: AppTheme.orange,
                    onChanged: (v) => setState(() => scanner = v),
                  ),
                  ListTile(
                    title: const Text('Français'),
                    trailing: const Icon(Icons.arrow_drop_down),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB3261E)),
              onPressed: () async {
                await auth.logout();
                if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
              },
              child: const Text('Se déconnecter'),
            ),
            const Spacer(),
            const Text('OMPAY Version - 1.1.0(35)', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }
}
