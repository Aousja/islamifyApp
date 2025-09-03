import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;


class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signUp(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Signup failed";
    }
  }

 Future<User?> login(String email, String password) async {
  try {
    UserCredential result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  } on FirebaseAuthException catch (e) {
    print("🔥 Firebase Login Error: ${e.code} - ${e.message}");
    throw e.message ?? "Login failed";
  }
}


  Future<void> logout() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;

  /// 🔹 Continue as Guest (Anonymous Login)
  Future<User?> signInAnonymously() async {
    try {
      UserCredential result = await _auth.signInAnonymously();
      return result.user;
    } catch (e) {
      throw "Guest login failed: $e";
    }
  }

  /// 🔹 Google Sign-In
    /// 🔹 Google Sign-In (works on Web + Mobile)
  Future<User?> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // ✅ For Web (Netlify build)
        GoogleAuthProvider googleProvider = GoogleAuthProvider();
        UserCredential result = await _auth.signInWithPopup(googleProvider);
        return result.user;
      } else {
        // ✅ For Android/iOS
        final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        if (googleUser == null) return null;

        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        UserCredential result =
            await _auth.signInWithCredential(credential);
        return result.user;
      }
    } catch (e) {
      throw "Google sign-in failed: $e";
    }
  }

  /// 🔹 Reset Password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw "Password reset failed: $e";
    }
  }
}
