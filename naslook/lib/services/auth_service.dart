import 'package:firebase_auth/firebase_auth.dart' as fb_auth;

class AuthService {
  AuthService({required this.auth});

  final fb_auth.FirebaseAuth auth;

  Stream<fb_auth.User?> get authStateChanges => auth.authStateChanges();

  fb_auth.User? get currentUser => auth.currentUser;

  Future<void> signOut() async {
    await auth.signOut();
  }

  // TODO(naslook:auth): Implement email/password sign-in and registration
  Future<fb_auth.UserCredential> signInWithEmailPassword({required String email, required String password}) async {
    return auth.signInWithEmailAndPassword(email: email, password: password);
  }

  // TODO(naslook:auth): Implement phone auth with verification flow
  Future<void> signInWithPhone({required String phoneNumber}) async {
    throw UnimplementedError('Phone auth is not yet implemented.');
  }

  // TODO(naslook:auth): Implement Google Sign-In
  Future<void> signInWithGoogle() async {
    throw UnimplementedError('Google Sign-In not yet implemented.');
  }

  // TODO(naslook:auth): Implement Apple Sign-In
  Future<void> signInWithApple() async {
    throw UnimplementedError('Apple Sign-In not yet implemented.');
  }
}

