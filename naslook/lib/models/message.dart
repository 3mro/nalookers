import 'package:cloud_firestore/cloud_firestore.dart';

enum MessageType { text, image, video, audio, location }

class Message {
  Message({
    required this.id,
    required this.threadId,
    required this.senderUid,
    required this.type,
    required this.content,
    required this.mediaUrls,
    required this.createdAt,
    required this.status,
  });

  final String id;
  final String threadId;
  final String senderUid;
  final MessageType type;
  final String? content;
  final List<String> mediaUrls;
  final Timestamp? createdAt;
  final String status; // sent|delivered|read

  factory Message.fromMap(String id, Map<String, dynamic> map) => Message(
        id: id,
        threadId: map['threadId'] as String,
        senderUid: map['senderUid'] as String,
        type: _typeFromString(map['type'] as String?),
        content: map['content'] as String?,
        mediaUrls: (map['mediaUrls'] as List<dynamic>? ?? <dynamic>[]).cast<String>(),
        createdAt: map['createdAt'] as Timestamp?,
        status: (map['status'] as String?) ?? 'sent',
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'threadId': threadId,
        'senderUid': senderUid,
        'type': type.name,
        'content': content,
        'mediaUrls': mediaUrls,
        'createdAt': createdAt,
        'status': status,
      };

  static MessageType _typeFromString(String? value) {
    switch (value) {
      case 'image':
        return MessageType.image;
      case 'video':
        return MessageType.video;
      case 'audio':
        return MessageType.audio;
      case 'location':
        return MessageType.location;
      case 'text':
      default:
        return MessageType.text;
    }
  }
}

