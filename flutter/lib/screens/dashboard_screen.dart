import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/transaction_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool balanceHidden = true;
  String mode = 'pay';
  final targetController = TextEditingController();
  final amountController = TextEditingController();
  final currency = NumberFormat.decimalPattern('fr_FR');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      if (auth.currentUser != null) {
        context.read<TransactionProvider>().loadHistory(auth.currentUser!.phone);
      }
    });
  }

  void validate() {
    if (targetController.text.isEmpty || amountController.text.isEmpty) return;
    Navigator.pushNamed(context, mode == 'pay' ? '/payment' : '/transfer', arguments: {
      'target': targetController.text,
      'amount': amountController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final txProvider = context.watch<TransactionProvider>();
    final user = auth.currentUser;

    return Scaffold(
      endDrawer: Drawer(
        backgroundColor: const Color(0xFF1A1A1C),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              const CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
              const SizedBox(height: 10),
              Text(user?.fullname ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(user?.phone ?? '', style: const TextStyle(color: AppTheme.textMuted)),
              const Divider(color: Colors.grey),
              ListTile(leading: const Icon(Icons.dark_mode), title: const Text('Sombre'), trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.orange)),
              ListTile(leading: const Icon(Icons.qr_code_scanner), title: const Text('Scanner'), trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.orange)),
              ListTile(leading: const Icon(Icons.language), title: const Text('Français'), trailing: const Icon(Icons.arrow_drop_down)),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Paramètres'),
                onTap: () => Navigator.pushNamed(context, '/settings'),
              ),
              const Spacer(),
              ListTile(
                leading: const Icon(Icons.power_settings_new, color: Colors.redAccent),
                title: const Text('Se déconnecter', style: TextStyle(color: Colors.redAccent)),
                onTap: () async {
                  await auth.logout();
                  if (context.mounted) Navigator.pushReplacementNamed(context, '/login');
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Builder(builder: (ctx) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(ctx).openEndDrawer()),
                    Container(
                      width: 64,
                      height: 64,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                      child: QrImageView(data: user?.phone ?? 'OMPAY', size: 50),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 22, color: Colors.white),
                    children: [
                      const TextSpan(text: 'Bonjour '),
                      TextSpan(text: user?.fullname.split(' ').first ?? '', style: const TextStyle(color: AppTheme.orange, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      balanceHidden ? '••••••• FCFA' : '${currency.format(user?.balance ?? 0)} FCFA',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    IconButton(
                      icon: Icon(balanceHidden ? Icons.visibility : Icons.visibility_off, color: AppTheme.textMuted),
                      onPressed: () => setState(() => balanceHidden = !balanceHidden),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Radio<String>(value: 'pay', groupValue: mode, activeColor: AppTheme.orange, onChanged: (v) => setState(() => mode = v!)),
                          const Text('Payer'),
                          const SizedBox(width: 16),
                          Radio<String>(value: 'transfer', groupValue: mode, activeColor: AppTheme.orange, onChanged: (v) => setState(() => mode = v!)),
                          const Text('Transférer'),
                        ],
                      ),
                      TextField(
                        controller: targetController,
                        decoration: InputDecoration(
                          hintText: mode == 'pay' ? 'Saisir le numéro/code marchand' : 'Saisir le numéro du destinataire',
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: 'Saisir le montant'),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(onPressed: validate, child: const Text('Valider')),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Pour toute autre opération', style: TextStyle(color: AppTheme.textMuted)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFF262626), borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppTheme.orange, borderRadius: BorderRadius.circular(6)),
                        child: const Text('Max it', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                      const SizedBox(width: 10),
                      const Text('Accéder à Max it'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Historique', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.refresh, color: AppTheme.orange),
                      onPressed: () {
                        if (user != null) context.read<TransactionProvider>().loadHistory(user.phone);
                      },
                    ),
                  ],
                ),
                if (txProvider.transactions.isEmpty)
                  const Text('Aucune transaction récente', style: TextStyle(color: AppTheme.textMuted))
                else
                  ...txProvider.transactions.take(5).map((tx) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFF2A2A2C),
                              child: Icon(tx.type == 'TRANSFER' ? Icons.north_east : Icons.credit_card, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(tx.type == 'TRANSFER' ? "Transfert d'argent" : 'Paiement marchand'),
                                  Text(tx.receiver, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                                ],
                              ),
                            ),
                            Text('- ${currency.format(tx.amount)} CFA', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      )),
                const SizedBox(height: 20),
                const Center(child: Text('OMPAY Version - 1.1.0(35)', style: TextStyle(fontSize: 11, color: AppTheme.textMuted))),
              ],
            ),
          );
        }),
      ),
    );
  }
}
