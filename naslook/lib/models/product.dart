import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  Product({
    required this.id,
    required this.ownerUid,
    required this.circleId,
    required this.title,
    required this.description,
    required this.price,
    required this.mediaUrls,
    required this.createdAt,
  });

  final String id;
  final String ownerUid;
  final String? circleId; // optional if listed in marketplace directly
  final String title;
  final String? description;
  final num price;
  final List<String> mediaUrls;
  final Timestamp? createdAt;

  factory Product.fromMap(String id, Map<String, dynamic> map) {
    return Product(
      id: id,
      ownerUid: map['ownerUid'] as String,
      circleId: map['circleId'] as String?,
      title: map['title'] as String,
      description: map['description'] as String?,
      price: (map['price'] as num?) ?? 0,
      mediaUrls: (map['mediaUrls'] as List<dynamic>? ?? <dynamic>[]).cast<String>(),
      createdAt: map['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
        'ownerUid': ownerUid,
        'circleId': circleId,
        'title': title,
        'description': description,
        'price': price,
        'mediaUrls': mediaUrls,
        'createdAt': createdAt,
      };
}

