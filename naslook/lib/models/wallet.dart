import 'package:cloud_firestore/cloud_firestore.dart';

class Wallet {
  Wallet({
    required this.uid,
    required this.balance,
  });

  final String uid;
  final num balance;

  factory Wallet.fromMap(String uid, Map<String, dynamic> map) => Wallet(
        uid: uid,
        balance: (map['balance'] as num?) ?? 0,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'balance': balance,
      };
}

class TransactionRecord {
  TransactionRecord({
    required this.id,
    required this.type,
    required this.amount,
    required this.fee,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String type; // payment|transfer|subscription|booking
  final num amount;
  final num fee; // 2.5% commission
  final String status; // pending|completed|failed
  final Timestamp? createdAt;

  factory TransactionRecord.fromMap(String id, Map<String, dynamic> map) => TransactionRecord(
        id: id,
        type: map['type'] as String,
        amount: (map['amount'] as num?) ?? 0,
        fee: (map['fee'] as num?) ?? 0,
        status: (map['status'] as String?) ?? 'pending',
        createdAt: map['createdAt'] as Timestamp?,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'type': type,
        'amount': amount,
        'fee': fee,
        'status': status,
        'createdAt': createdAt,
      };
}

