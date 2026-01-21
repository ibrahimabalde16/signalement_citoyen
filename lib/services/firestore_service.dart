import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/report_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addReport(ReportModel report) async {
    await _db.collection('reports').add(report.toMap());
  }

  Stream<List<ReportModel>> getReports() {
    return _db.collection('reports')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ReportModel.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> updateReportStatus(String id, String status) async {
    await _db.collection('reports').doc(id).update({'status': status});
  }
}
