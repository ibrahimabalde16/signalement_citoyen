import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/storage_service.dart';
import '../services/location_service.dart';
import '../services/firestore_service.dart';
import '../models/report_model.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ReportFormPage extends StatefulWidget {
  const ReportFormPage({super.key});

  @override
  State<ReportFormPage> createState() => _ReportFormPageState();
}

class _ReportFormPageState extends State<ReportFormPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  File? imageFile;
  bool loading = false;

  final StorageService _storage = StorageService();
  final FirestoreService _firestore = FirestoreService();
  final LocationService _location = LocationService();

  final User? currentUser = FirebaseAuth.instance.currentUser;

Future<void> pickImage() async {
  final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (picked != null) {
    setState(() {
      imageFile = File(picked.path);
    });
  }
}


  Future<void> submitReport() async {
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Utilisateur non connecté")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      // 📍 Position GPS
      final position = await _location.getCurrentLocation();

      // 🖼 Upload image
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await _storage.uploadImage(
          imageFile!,
          "reports/${DateTime.now().millisecondsSinceEpoch}.png",
        );
      }

      // 🧑 Infos utilisateur
      final uid = currentUser!.uid;
      final email = currentUser!.email ?? "inconnu";
      final name = currentUser!.displayName;

      // 📦 Création du modèle
      final report = ReportModel(
        title: titleController.text.trim(),
        description: descController.text.trim(),
        imageUrl: imageUrl,
        latitude: position.latitude,
        longitude: position.longitude,
        date: DateTime.now(),
        userId: uid,
        userEmail: email,
        userName: name,
        status: "en_attente",
      );

      await _firestore.addReport(report);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Signalement envoyé !")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : $e")),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nouveau signalement")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Titre"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 3,
            ),
            const SizedBox(height: 10),

            imageFile != null
                ? Image.file(imageFile!, height: 150)
                : const SizedBox(),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Ajouter une image"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : submitReport,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Envoyer le signalement"),
            ),
          ],
        ),
      ),
    );
  }
}
