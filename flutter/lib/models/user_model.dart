class UserModel {
  final int id;
  final String fullname;
  final String phone;
  final double balance;

  UserModel({
    required this.id,
    required this.fullname,
    required this.phone,
    required this.balance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      fullname: json['fullname'],
      phone: json['phone'],
      balance: (json['balance'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullname': fullname,
        'phone': phone,
        'balance': balance,
      };
}
