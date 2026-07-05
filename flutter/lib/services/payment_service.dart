import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import '../models/transaction_model.dart';

class PaymentService {
  Future<TransactionModel> pay({
    required String payerPhone,
    required String merchantCode,
    required double amount,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.payments),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'payerPhone': payerPhone,
        'merchantCode': merchantCode,
        'amount': amount,
      }),
    );

    if (response.statusCode == 200) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    }
    throw Exception(_extractError(response.body));
  }

  String _extractError(String body) {
    try {
      final json = jsonDecode(body);
      return json['message'] ?? 'Paiement échoué';
    } catch (_) {
      return 'Erreur de connexion au serveur';
    }
  }
}
