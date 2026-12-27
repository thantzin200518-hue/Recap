import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../main.dart';

class AuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  Future<UserCredential> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
  Future<UserCredential> register(String email, String password, String name) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(), password: password,
    );
    await credential.user?.updateDisplayName(name.trim());
    if (firebaseReady && credential.user != null) {
      await FirebaseFirestore.instance.collection('users').doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'displayName': name.trim(),
        'email': email.trim(),
        'preferredLanguage': 'my',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
    return credential;
  }
  Future<void> signOut() => _auth.signOut();
}
