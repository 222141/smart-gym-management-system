class Payment {
  final int id;
  final int memberId;
  final double amount;
  final String date;
  final String status;

  Payment({
    required this.id,
    required this.memberId,
    required this.amount,
    required this.date,
    required this.status,
  });

  factory Payment.fromMap(Map<dynamic, dynamic> map) {
    return Payment(
      id: map['id'] as int,
      memberId: map['memberId'] as int,
      amount: (map['amount'] as num).toDouble(),
      date: map['date'] as String,
      status: map['status'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'amount': amount,
      'date': date,
      'status': status,
    };
  }
}
