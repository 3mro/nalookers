import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;

import 'package:naslook/models/app_user.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) => FirebaseFirestore.instance);
final firebaseAuthStateProvider = Provider<fb_auth.FirebaseAuth>((ref) => fb_auth.FirebaseAuth.instance);

final profileStreamProvider = StreamProvider<AppUser?>((ref) {
  final auth = ref.watch(firebaseAuthStateProvider);
  final firestore = ref.watch(firestoreProvider);

  return auth.authStateChanges().asyncExpand((fb_auth.User? user) {
    if (user == null) {
      return Stream<AppUser?>.value(null);
    }
    final docRef = firestore.collection('users').doc(user.uid);
    return docRef.snapshots().map((doc) {
      if (!doc.exists) return null;
      return AppUser.fromMap(doc.data()!..['uid'] = doc.id);
    });
  });
});

