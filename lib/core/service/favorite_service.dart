import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class FavoriteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  Stream<List<Map<String, dynamic>>> getFavoriteTeamsStream() {
    final uid = currentUserId;
    if (uid == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('favorite_teams')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<void> toggleFavoriteTeam({
    required String teamId,
    required String teamName,
    String? teamLogo,
    String? firstColor,
  }) async {
    final uid = currentUserId;
    if (uid == null) return;

    final docRef = _firestore.collection('users').doc(uid).collection('favorite_teams').doc(teamId);

    final doc = await docRef.get();
    if (doc.exists) {
      await docRef.delete();
      debugPrint('Removed from favorites: $teamName');
    } else {
      await docRef.set({
        'teamId': teamId,
        'teamName': teamName,
        'teamLogo': teamLogo ?? '',
        'firstColor': firstColor ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
      debugPrint('Added to favorites: $teamName');
    }
  }

  Future<bool> isTeamFavorite(String teamId) async {
    final uid = currentUserId;
    if (uid == null) return false;

    final doc = await _firestore.collection('users').doc(uid).collection('favorite_teams').doc(teamId).get();

    return doc.exists;
  }
}
