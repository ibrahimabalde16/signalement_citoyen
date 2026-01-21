import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/report_model.dart';
import 'map_page.dart';

class ReportListPage extends StatelessWidget {
  const ReportListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService _firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text("Mes signalements")),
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
                subtitle: Text(report.status),
                trailing: IconButton(
                  icon: const Icon(Icons.map),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MapPage(latitude: report.latitude, longitude: report.longitude),
                      ),
                    );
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
