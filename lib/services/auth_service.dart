import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'service.dart';
import 'dart:typed_data';

class AuthService {

  static final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // cek login
  static bool get isLoggedIn =>
      _auth.currentUser != null;

  // current user
  static User? get currentUser =>
      _auth.currentUser;

  // foto profil saat ini
  static String? get photoURL =>
      _auth.currentUser?.photoURL;

  // =========================
  // UPLOAD FOTO PROFIL
  // =========================

  /// Upload foto profil lewat backend (yang akses Cloudinary), lalu simpan
  /// URL-nya ke Firebase Auth & Firestore. Mengembalikan secure URL.
  static Future<String> uploadProfilePhoto(Uint8List bytes) async {
    final user = currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User belum login',
      );
    }

    final idToken = await user.getIdToken();
    if (idToken == null) {
      throw FirebaseAuthException(
        code: 'invalid-token',
        message: 'Gagal mendapatkan token autentikasi',
      );
    }

    final url = await ApiService.uploadProfilePhoto(bytes, idToken);

    await user.updatePhotoURL(url);
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({
      'photoURL': url,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return url;
  }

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
  // GOOGLE LOGIN
  // =========================

  static Future<UserCredential?> loginWithGoogle() async {
    final googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    final user = userCredential.user;

    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'createdAt': FieldValue.serverTimestamp(),
        'email': user.email ?? '',
        'name': user.displayName ?? user.email ?? 'User Google',
        'photoURL': user.photoURL ?? '',
        'provider': 'google',
        'uid': user.uid,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    return userCredential;
  }

  // =========================
  // RESET PASSWORD
  // =========================

  static Future<void> resetPassword({
    required String email,
  }) async {
    await _auth.sendPasswordResetEmail(
      email: email,
    );
  }

  // =========================
  // UPDATE PROFILE
  // =========================

  static Future<void> updateUserProfile({
    required String name,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User belum login',
      );
    }

    await user.updateDisplayName(name);

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({
      'name': name,
      'email': user.email ?? '',
      'uid': user.uid,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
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
    await GoogleSignIn().signOut();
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
