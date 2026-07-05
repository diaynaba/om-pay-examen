import 'package:flutter/foundation.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';

class TransactionProvider extends ChangeNotifier {
  final TransactionService _service = TransactionService();

  List<TransactionModel> transactions = [];
  bool loading = false;

  Future<void> loadHistory(String phone) async {
    loading = true;
    notifyListeners();
    try {
      transactions = await _service.getHistory(phone);
    } catch (_) {
      transactions = [];
    }
    loading = false;
    notifyListeners();
  }
}
