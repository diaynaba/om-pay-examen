import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import '../models/transaction_model.dart';

class TransferService {
  Future<TransactionModel> transfer({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.transfers),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'senderPhone': senderPhone,
        'receiverPhone': receiverPhone,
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
      return json['message'] ?? 'Transfert échoué';
    } catch (_) {
      return 'Erreur de connexion au serveur';
    }
  }
}
