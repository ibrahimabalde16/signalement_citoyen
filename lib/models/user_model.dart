class UserModel {
  String? id;          // UID Firebase Auth
  final String email;
  final String? name;   // Nom complet (optionnel)
  final String? phone;  // Numéro de téléphone (optionnel)
  final String role;    // "citoyen" ou "admin"
  final String? photoUrl; // URL de photo de profil (optionnel)
  final DateTime createdAt;

  UserModel({
    this.id,
    required this.email,
    this.name,
    this.phone,
    this.role = "citoyen",
    this.photoUrl,
    required this.createdAt,
  });

  // Convertir l'objet en Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'phone': phone,
      'role': role,
      'photoUrl': photoUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Créer un objet UserModel à partir d'une Map Firestore
  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      id: docId,
      email: map['email'],
      name: map['name'],
      phone: map['phone'],
      role: map['role'] ?? 'citoyen',
      photoUrl: map['photoUrl'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
