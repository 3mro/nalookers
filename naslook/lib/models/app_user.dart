import 'package:cloud_firestore/cloud_firestore.dart';

enum UserType { personal, business, professional }

class AppUser {
  AppUser({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.photoURL,
    required this.type,
    required this.bio,
    required this.privacy,
    required this.location,
    required this.createdAt,
  });

  final String uid;
  final String? displayName;
  final String? email;
  final String? photoURL;
  final UserType type;
  final String? bio;
  final String? privacy;
  final GeoPoint? location;
  final Timestamp? createdAt;

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] as String,
      displayName: map['displayName'] as String?,
      email: map['email'] as String?,
      photoURL: map['photoURL'] as String?,
      type: _userTypeFromString(map['type'] as String?),
      bio: map['bio'] as String?,
      privacy: map['privacy'] as String?,
      location: map['location'] as GeoPoint?,
      createdAt: map['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uid': uid,
      'displayName': displayName,
      'email': email,
      'photoURL': photoURL,
      'type': type.name,
      'bio': bio,
      'privacy': privacy,
      'location': location,
      'createdAt': createdAt,
    };
  }

  static UserType _userTypeFromString(String? value) {
    switch (value) {
      case 'business':
        return UserType.business;
      case 'professional':
        return UserType.professional;
      case 'personal':
      default:
        return UserType.personal;
    }
  }
}

