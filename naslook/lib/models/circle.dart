import 'package:cloud_firestore/cloud_firestore.dart';

enum CircleType { social, business, event, mobile }

class Circle {
  Circle({
    required this.id,
    required this.name,
    required this.type,
    required this.ownerUid,
    required this.description,
    required this.members,
    required this.rating,
    required this.createdAt,
  });

  final String id;
  final String name;
  final CircleType type;
  final String ownerUid;
  final String? description;
  final List<String> members;
  final num rating;
  final Timestamp? createdAt;

  factory Circle.fromMap(String id, Map<String, dynamic> map) {
    return Circle(
      id: id,
      name: map['name'] as String,
      type: _typeFromString(map['type'] as String?),
      ownerUid: map['ownerUid'] as String,
      description: map['description'] as String?,
      members: (map['members'] as List<dynamic>? ?? <dynamic>[]).cast<String>(),
      rating: (map['rating'] as num?) ?? 0,
      createdAt: map['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
        'name': name,
        'type': type.name,
        'ownerUid': ownerUid,
        'description': description,
        'members': members,
        'rating': rating,
        'createdAt': createdAt,
      };

  static CircleType _typeFromString(String? value) {
    switch (value) {
      case 'business':
        return CircleType.business;
      case 'event':
        return CircleType.event;
      case 'mobile':
        return CircleType.mobile;
      case 'social':
      default:
        return CircleType.social;
    }
  }
}

