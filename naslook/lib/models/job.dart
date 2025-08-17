import 'package:cloud_firestore/cloud_firestore.dart';

class Job {
  Job({
    required this.id,
    required this.circleId,
    required this.title,
    required this.description,
    required this.createdBy,
    required this.createdAt,
  });

  final String id;
  final String circleId;
  final String title;
  final String? description;
  final String createdBy;
  final Timestamp? createdAt;

  factory Job.fromMap(String id, Map<String, dynamic> map) => Job(
        id: id,
        circleId: map['circleId'] as String,
        title: map['title'] as String,
        description: map['description'] as String?,
        createdBy: map['createdBy'] as String,
        createdAt: map['createdAt'] as Timestamp?,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'circleId': circleId,
        'title': title,
        'description': description,
        'createdBy': createdBy,
        'createdAt': createdAt,
      };
}

