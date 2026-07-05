class TransactionModel {
  final int id;
  final String type;
  final String sender;
  final String receiver;
  final double amount;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.type,
    required this.sender,
    required this.receiver,
    required this.amount,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      type: json['type'],
      sender: json['sender'],
      receiver: json['receiver'],
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
