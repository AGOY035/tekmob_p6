import 'dart:io';
import 'package:flutter/material.dart';
import '../models/report.dart';

class ReportCard extends StatelessWidget {
  final Report report;

  const ReportCard({
    super.key,
    required this.report,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.file(
          File(report.imagePath),
          width: 60,
          fit: BoxFit.cover,
        ),
        title: Text(report.title),
        subtitle: Text(
          'Lat: ${report.latitude}\nLng: ${report.longitude}',
        ),
      ),
    );
  }
}