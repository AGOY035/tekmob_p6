import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../services/camera_service.dart';
import '../services/location_service.dart';
import 'history_page.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() =>
      _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  File? image;

  double lat = 0;
  double lng = 0;

  Future<void> pickImage() async {
    image =
        await CameraService().takePicture();

    if (image != null) {
      final pos =
          await LocationService().getLocation();

      setState(() {
        lat = pos.latitude;
        lng = pos.longitude;
      });
    }
  }

  Future<void> saveReport() async {
    if (titleController.text.isEmpty ||
        descController.text.isEmpty ||
        image == null) {
      return;
    }

    final db = await DatabaseHelper.database();

    await db.insert('reports', {
      'title': titleController.text,
      'description': descController.text,
      'imagePath': image!.path,
      'latitude': lat,
      'longitude': lng,
    });

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      'lastReporter',
      titleController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Laporan berhasil disimpan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pelaporan Lapangan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const HistoryPage(),
                ),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration:
                  const InputDecoration(
                labelText: 'Judul',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration:
                  const InputDecoration(
                labelText: 'Deskripsi',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: pickImage,
              child:
                  const Text("Ambil Foto"),
            ),
            const SizedBox(height: 20),
            if (image != null)
              Image.file(
                image!,
                height: 150,
              ),
            const SizedBox(height: 20),
            Text(
              "Latitude : $lat",
            ),
            Text(
              "Longitude : $lng",
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveReport,
              child:
                  const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}