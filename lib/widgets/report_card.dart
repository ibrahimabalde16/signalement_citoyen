import 'package:flutter/material.dart';
import '../models/report_model.dart';
import '../screens/map_page.dart';

class ReportCard extends StatelessWidget {
  final ReportModel report;

  const ReportCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        title: Text(report.title),
        subtitle: Text("Statut: ${report.status}"),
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
      ),
    );
  }
}
