import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/report_model.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService _firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Admin")),
      body: StreamBuilder<List<ReportModel>>(
        stream: _firestore.getReports(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final reports = snapshot.data!;
          if (reports.isEmpty) return const Center(child: Text("Aucun signalement"));

          return ListView.builder(
            itemCount: reports.length,
            itemBuilder: (context, index) {
              final report = reports[index];
              return ListTile(
                title: Text(report.title),
                subtitle: Text("Status: ${report.status}"),
                trailing: DropdownButton<String>(
                  value: report.status,
                  items: const [
                    DropdownMenuItem(value: "En attente", child: Text("En attente")),
                    DropdownMenuItem(value: "En cours", child: Text("En cours")),
                    DropdownMenuItem(value: "Résolu", child: Text("Résolu")),
                  ],
                  onChanged: (value) {
                    if (value != null) _firestore.updateReportStatus(report.id!, value);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
