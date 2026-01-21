class ReportModel {
  String? id; // id Firestore
  final String title;
  final String description;
  final String? imageUrl;
  final double latitude;
  final double longitude;
  final DateTime date;

  // 🔹 Infos utilisateur
  final String userId;
  final String userEmail;
  final String? userName;

  // 🔹 Statut
  final String status; // "en_attente", "en_cours", "resolu"

  ReportModel({
    this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.date,
    required this.userId,
    required this.userEmail,
    this.userName,
    this.status = "en_attente",
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'date': date.toIso8601String(),
      'userId': userId,
      'userEmail': userEmail,
      'userName': userName,
      'status': status,
    };
  }

  factory ReportModel.fromMap(Map<String, dynamic> map, String docId) {
    return ReportModel(
      id: docId,
      title: map['title'],
      description: map['description'],
      imageUrl: map['imageUrl'],
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      date: DateTime.parse(map['date']),
      userId: map['userId'],
      userEmail: map['userEmail'],
      userName: map['userName'],
      status: map['status'] ?? "en_attente",
    );
  }
}
