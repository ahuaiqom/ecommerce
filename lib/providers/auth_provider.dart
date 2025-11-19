import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ecommerce/data/services/firebase_auth_service.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuthService _service = FirebaseAuthService();

  User? currentUser;
  bool isLoading = false;

  AuthProvider() {
    _service.authStateChanges().listen((user) {
      currentUser = user;
      notifyListeners();
    });
  }

  Future<String?> signIn(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      await _service.signIn(email: email, password: password);

      isLoading = false;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      isLoading = false;
      notifyListeners();
      return e.message ?? "Failed to sign in";
    } catch (_) {
      isLoading = false;
      notifyListeners();
      return "Unexpected error when signing in";
    }
  }

  /// ⬇️ sekarang signUp butuh name juga
  Future<String?> signUp(String name, String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      await _service.signUp(name: name, email: email, password: password);

      isLoading = false;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      isLoading = false;
      notifyListeners();
      return e.message ?? "Failed to sign up";
    } catch (_) {
      isLoading = false;
      notifyListeners();
      return "Unexpected error when signing up";
    }
  }

  Future<void> signOut() async {
    await _service.signOut();
  }
}
