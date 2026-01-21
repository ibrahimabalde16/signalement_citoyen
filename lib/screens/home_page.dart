import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'report_form_page.dart';
import 'report_list_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService _auth = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Signalement Citoyen"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _auth.logout();
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const LoginPage()));
            },
          )
        ],
      ),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ElevatedButton(
            child: const Text("Nouveau signalement"),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ReportFormPage()));
            },
          ),
          ElevatedButton(
            child: const Text("Voir mes signalements"),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ReportListPage()));
            },
          ),
        ]),
      ),
    );
  }
}
