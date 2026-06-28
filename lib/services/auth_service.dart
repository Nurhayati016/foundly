import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login gagal. Periksa kembali email dan password.';
    } catch (_) {
      return 'Terjadi kesalahan saat login. Coba lagi.';
    }
  }

  Future<String?> register(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user?.updateDisplayName(name);
      await _db.collection('users').doc(userCredential.user?.uid).set({
        'name': name,
        'email': email,
        'phone': phone,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Registrasi gagal. Coba lagi.';
    } catch (_) {
      return 'Terjadi kesalahan saat registrasi. Coba lagi.';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
