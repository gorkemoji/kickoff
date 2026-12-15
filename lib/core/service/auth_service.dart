import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/hive_client.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential?> createUserWithEmailAndPassword({required String email, required String password}) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return credential;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<UserCredential?> signInWithEmailAndPassword({required String email, required String password}) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return credential;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null && !user.emailVerified) await user.sendEmailVerification();
  }

  Future<void> reloadUser() async {
    final user = _auth.currentUser;
    if (user != null) await user.reload();
  }

  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final uid = user.uid;

    try {
      final favoriteDocs = await FirebaseFirestore.instance.collection('users').doc(uid).collection('favorite_teams').get();

      for (final doc in favoriteDocs.docs) {
        await doc.reference.delete();
      }
      await FirebaseFirestore.instance.collection('users').doc(uid).delete();
    } catch (e) {
      debugPrint('Firestore user data deletion warning: $e');
    }

    await HiveClient.clearAllBoxes();

    try {
      await user.delete();
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await HiveClient.clearAllBoxes();
    await _auth.signOut();
  }
}
