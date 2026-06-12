import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/report.dart';
import '../widgets/report_card.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() =>
      _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Report> reports = [];

  Future<void> loadData() async {
    final db = await DatabaseHelper.database();

    final data =
        await db.query('reports');

    setState(() {
      reports =
          data.map((e) => Report.fromMap(e)).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Laporan"),
      ),
      body: ListView.builder(
        itemCount: reports.length,
        itemBuilder: (context, index) {
          return ReportCard(
            report: reports[index],
          );
        },
      ),
    );
  }
}