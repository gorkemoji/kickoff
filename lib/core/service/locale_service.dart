import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/hive_client.dart';

class LocaleService {
  static const String _settingsBox = 'settings_box';
  static const String _localeKey = 'selected_locale';

  FirebaseFirestore get _firestore => FirebaseFirestore.instance;
  FirebaseAuth get _auth => FirebaseAuth.instance;

  /// Yerel hafızadan (Hive) kayıtlı dili okur
  Future<String?> getSavedLocaleCode() async {
    try {
      final box = await HiveClient.getBox(_settingsBox);
      return box.get(_localeKey) as String?;
    } catch (e) {
      debugPrint('Locale read error: $e');
      return null;
    }
  }

  /// Dili yerel hafızaya (Hive) yazar
  Future<void> saveLocaleCode(String languageCode) async {
    try {
      final box = await HiveClient.getBox(_settingsBox);
      await box.put(_localeKey, languageCode);
    } catch (e) {
      debugPrint('Locale local save error: $e');
    }
  }

  /// Firestore'daki kullanıcı dil tercihini günceller
  Future<void> saveLocaleToFirestore(String languageCode) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    try {
      await _firestore.collection('users').doc(uid).set(
        {'language': languageCode},
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('Firestore locale save error: $e');
    }
  }

  /// Firestore'dan kullanıcı dil tercihini okur
  Future<String?> getLocaleFromFirestore() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;

    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return doc.data()!['language'] as String?;
      }
    } catch (e) {
      debugPrint('Firestore locale fetch error: $e');
    }
    return null;
  }
}