import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  Event({
    required this.id,
    required this.circleId,
    required this.name,
    required this.description,
    required this.startsAt,
    required this.endsAt,
  });

  final String id;
  final String circleId;
  final String name;
  final String? description;
  final Timestamp? startsAt;
  final Timestamp? endsAt;

  factory Event.fromMap(String id, Map<String, dynamic> map) => Event(
        id: id,
        circleId: map['circleId'] as String,
        name: map['name'] as String,
        description: map['description'] as String?,
        startsAt: map['startsAt'] as Timestamp?,
        endsAt: map['endsAt'] as Timestamp?,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'circleId': circleId,
        'name': name,
        'description': description,
        'startsAt': startsAt,
        'endsAt': endsAt,
      };
}

