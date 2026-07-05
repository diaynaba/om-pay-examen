import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import '../models/transaction_model.dart';

class TransactionService {
  Future<List<TransactionModel>> getHistory(String phone) async {
    final response = await http.get(Uri.parse('${ApiConstants.transactions}?phone=$phone'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => TransactionModel.fromJson(e)).toList();
    }
    throw Exception('Impossible de récupérer l\'historique');
  }
}
