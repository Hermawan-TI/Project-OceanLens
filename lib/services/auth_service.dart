import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {

  static final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // cek login
  static bool get isLoggedIn =>
      _auth.currentUser != null;

  // current user
  static User? get currentUser =>
      _auth.currentUser;

  // =========================
  // LOGIN
  // =========================

  static Future<UserCredential>
  login({

    required String email,
    required String password,

  }) async {

    return await _auth
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // =========================
  // REGISTER
  // =========================

  static Future<UserCredential>
  register({

    required String name,
    required String email,
    required String password,

  }) async {

    UserCredential credential = await _auth
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Simpan data user ke Firestore
    await FirebaseFirestore.instance
        .collection('users')
        .doc(credential.user?.uid ?? '0')
        .set({
      'createdAt': FieldValue.serverTimestamp(),
      'email': email,
      'name': name,
      'uid': credential.user?.uid ?? '0',
    });

    return credential;
  }

  // =========================
  // LOGOUT
  // =========================

  static Future<void> logout() async {
    await _auth.signOut();
  }

  // =========================
  // GET USER DATA
  // =========================

  static Future<DocumentSnapshot<Map<String, dynamic>>?> getUserData() async {
    final user = currentUser;
    if (user == null) return null;
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
  }
}