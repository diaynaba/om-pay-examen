import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/auth_provider.dart';
import '../services/transfer_service.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final phoneController = TextEditingController();
  final amountController = TextEditingController();
  final TransferService _service = TransferService();
  bool loading = false;
  String? error;
  bool success = false;
  bool argsApplied = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!argsApplied) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      if (args != null) {
        phoneController.text = args['target'] ?? '';
        amountController.text = args['amount'] ?? '';
      }
      argsApplied = true;
    }
  }

  Future<void> transfer() async {
    final user = context.read<AuthProvider>().currentUser;
    if (user == null || phoneController.text.isEmpty || amountController.text.isEmpty) return;
    setState(() { loading = true; error = null; });
    try {
      await _service.transfer(
        senderPhone: user.phone,
        receiverPhone: phoneController.text,
        amount: double.parse(amountController.text),
      );
      setState(() { loading = false; success = true; });
      await Future.delayed(const Duration(milliseconds: 1200));
      if (mounted) Navigator.pushReplacementNamed(context, '/dashboard');
    } catch (e) {
      setState(() {
        loading = false;
        error = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transférer'), backgroundColor: AppTheme.background),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Numéro du destinataire', style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
              const SizedBox(height: 6),
              TextField(controller: phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(hintText: '77 xxx xx xx')),
              const SizedBox(height: 16),
              const Text('Montant', style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
              const SizedBox(height: 6),
              TextField(controller: amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: '0 FCFA')),
              if (error != null) ...[
                const SizedBox(height: 10),
                Text(error!, style: const TextStyle(color: Colors.redAccent)),
              ],
              if (success) ...[
                const SizedBox(height: 10),
                const Text('Transfert effectué avec succès !', style: TextStyle(color: Colors.green)),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: loading ? null : transfer,
                child: Text(loading ? 'Traitement...' : 'Transférer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
