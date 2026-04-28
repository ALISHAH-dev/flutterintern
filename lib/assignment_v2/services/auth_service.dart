import 'package:firebase_auth/firebase_auth.dart';
import 'database_service.dart';
import 'dart:async';

class AuthService {
  FirebaseAuth? _auth;
  final DatabaseService _db = DatabaseService();

  AuthService() {
    try {
      _auth = FirebaseAuth.instance;
    } catch (e) {
      _auth = null;
    }
  }

  Stream<User?> get userStream {
    if (_auth == null) return Stream.value(null);
    return _auth!.authStateChanges();
  }

  Future<User?> signUp(String email, String password, String name) async {

    if (_auth == null || _auth!.app.options.apiKey.contains('Dummy')) {
      await Future.delayed(const Duration(seconds: 1));
      return null;
    }

    try {

      UserCredential result = await _auth!.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 10));
      
      User? user = result.user;
      if (user != null) {
        await _db.updateUserData(user.uid, name, email);
      }
      return user;
    } on TimeoutException {
      throw Exception("Connection timed out. Please check your internet.");
    } catch (e) {
      rethrow;
    }
  }

  Future<User?> signIn(String email, String password) async {
    if (_auth == null) throw Exception("Firebase not initialized");
    try {
      UserCredential result = await _auth!.signInWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 10));
      return result.user;
    } on TimeoutException {
      throw Exception("Connection timed out.");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    if (_auth == null) return;
    await _auth!.signOut();
  }
}
