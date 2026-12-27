import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../main.dart';

class UserDataService {
  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  Future<void> saveToWatchlist(String movieId) async {
    if (!firebaseReady || _uid == null) return;
    await FirebaseFirestore.instance
        .collection('users').doc(_uid)
        .collection('watchlist').doc(movieId)
        .set({'movieId': movieId, 'savedAt': FieldValue.serverTimestamp()});
  }

  Future<void> removeFromWatchlist(String movieId) async {
    if (!firebaseReady || _uid == null) return;
    await FirebaseFirestore.instance
        .collection('users').doc(_uid)
        .collection('watchlist').doc(movieId).delete();
  }

  Future<Set<String>> getWatchlist() async {
    if (!firebaseReady || _uid == null) return {};
    final snapshot = await FirebaseFirestore.instance
        .collection('users').doc(_uid).collection('watchlist').get();
    return snapshot.docs.map((doc) => doc.id).toSet();
  }

  Future<void> saveHistory(String movieId, {double progress = 0}) async {
    if (!firebaseReady || _uid == null) return;
    await FirebaseFirestore.instance
        .collection('users').doc(_uid)
        .collection('history').doc(movieId)
        .set({
          'movieId': movieId,
          'progress': progress,
          'lastOpenedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
  }
}
