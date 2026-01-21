import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 🔐 Connexion
  Future<User?> login(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } catch (e) {
      print("Erreur login: $e");
      return null;
    }
  }

  // 📝 Inscription conforme à TON UserModel
  Future<User?> register({
    required String email,
    required String password,
    String? name,
    String? phone,
  }) async {
    try {
      // 1️⃣ Création compte Firebase Auth
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = cred.user!.uid;

      // 2️⃣ Création de l’objet UserModel
      final userModel = UserModel(
        id: uid,
        email: email,
        name: name?.isEmpty == true ? null : name,
        phone: phone?.isEmpty == true ? null : phone,
        role: "citoyen",
        photoUrl: null,
        createdAt: DateTime.now(),
      );

      // 3️⃣ Sauvegarde dans Firestore
      await _db.collection("users").doc(uid).set(userModel.toMap());

      return cred.user;
    } catch (e) {
      print("Erreur inscription: $e");
      return null;
    }
  }

  // 🚪 Déconnexion
  Future<void> logout() async {
    await _auth.signOut();
  }
}
