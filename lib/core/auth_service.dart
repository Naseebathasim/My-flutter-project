import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) {
    return _signIn(email: email, password: password, rememberMe: rememberMe);
  }

  Future<UserCredential> _signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    await configureSessionPersistence(rememberMe);
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential> createAccount({
    required String name,
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    await configureSessionPersistence(rememberMe);
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'missing-user',
        message: 'Account was created but Firebase did not return a user.',
      );
    }

    final trimmedName = name.trim();
    final trimmedEmail = email.trim();

    await user.updateDisplayName(trimmedName);
    await _createUserProfile(
      uid: user.uid,
      name: trimmedName,
      email: trimmedEmail,
    );
    await user.sendEmailVerification();
    return credential;
  }

  Future<void> _createUserProfile({
    required String uid,
    required String name,
    required String email,
  }) {
    final now = FieldValue.serverTimestamp();

    return _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'role': 'customer',
      'emailVerified': false,
      'createdAt': now,
      'updatedAt': now,
    }, SetOptions(merge: true));
  }

  Future<void> resetPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> configureSessionPersistence(bool rememberMe) async {
    if (!kIsWeb) {
      return;
    }

    await _auth.setPersistence(
      rememberMe ? Persistence.LOCAL : Persistence.SESSION,
    );
  }

  Future<void> signOut() {
    return _auth.signOut();
  }

  String errorMessage(Object error) {
    if (error is! FirebaseAuthException) {
      if (error is FirebaseException && error.code == 'permission-denied') {
        return 'Firestore rules blocked saving this user profile.';
      }
      return 'Something went wrong. Please try again.';
    }

    switch (error.code) {
      case 'invalid-email':
        return 'Enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email or password is incorrect.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'missing-email':
        return 'Enter your email address.';
      case 'operation-not-allowed':
        return 'Email/password sign-in is disabled in Firebase Console.';
      case 'network-request-failed':
        return 'Network error. Check your connection and try again.';
      case 'missing-user':
        return error.message ?? 'Account created, but user data was missing.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }
}
