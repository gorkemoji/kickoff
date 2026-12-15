import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';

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

  Stream<List<Map<String, dynamic>>> getFavoriteMatchesStream() {
    final uid = currentUserId;
    if (uid == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('favorite_matches')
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
      debugPrint('Removed team from favorites: $teamName');
    } else {
      await docRef.set({
        'teamId': teamId,
        'teamName': teamName,
        'teamLogo': teamLogo ?? '',
        'firstColor': firstColor ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
      debugPrint('Added team to favorites: $teamName');
    }
  }

  Future<bool> toggleFavoriteMatch(MatchItem match) async {
    final uid = currentUserId;
    if (uid == null) return false;

    final docRef = _firestore.collection('users').doc(uid).collection('favorite_matches').doc(match.id);

    final doc = await docRef.get();
    if (doc.exists) {
      await docRef.delete();
      debugPrint('Removed match from favorites: ${match.id}');
      return false;
    } else {
      await docRef.set({
        'matchId': match.id,
        'homeTeamName': match.homeTeam.name,
        'awayTeamName': match.awayTeam.name,
        'homeLogo': match.homeTeam.logoPath ?? '',
        'awayLogo': match.awayTeam.logoPath ?? '',
        'homeScore': match.homeScore ?? 0,
        'awayScore': match.awayScore ?? 0,
        'status': match.status.name,
        'statusDescription': match.statusDescription,
        'startTimeIso': match.startTime?.toIso8601String() ?? '',
        'leagueName': match.leagueName,
        'createdAt': FieldValue.serverTimestamp(),
      });
      debugPrint('Added match to favorites: ${match.id}');
      return true;
    }
  }

  Future<bool> isTeamFavorite(String teamId) async {
    final uid = currentUserId;
    if (uid == null) return false;

    final doc = await _firestore.collection('users').doc(uid).collection('favorite_teams').doc(teamId).get();
    return doc.exists;
  }

  Future<bool> isMatchFavorite(String matchId) async {
    final uid = currentUserId;
    if (uid == null) return false;

    final doc = await _firestore.collection('users').doc(uid).collection('favorite_matches').doc(matchId).get();
    return doc.exists;
  }
}
