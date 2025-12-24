// lib/add_activity_page.dart

import 'package:flutter/material.dart';
import 'model/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  // GlobalKey untuk form untuk validasi
  final _formKey = GlobalKey<FormState>();

  // State untuk menyimpan nilai input
  String _activityName = '';
  String _activityCategory = 'Belajar'; // Default value
  double _duration = 1.0; // Default value (1 jam)
  bool _isCompleted = false;
  String _notes = '';

  final List<String> _categories = [
    'Belajar',
    'Ibadah',
    'Olahraga',
    'Hiburan',
    'Lainnya'
  ];

  // Fungsi untuk menampilkan AlertDialog saat validasi gagal
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Kesalahan Input'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Fungsi untuk menyimpan data dan navigasi kembali
  void _saveActivity() {
    // Validasi: Nama Aktivitas wajib diisi
    if (_activityName.isEmpty) {
      _showErrorDialog('Nama Aktivitas wajib diisi.');
      return;
    }

    // Buat objek Activity baru
    final newActivity = Activity(
      name: _activityName,
      category: _activityCategory,
      duration: _duration,
      isCompleted: _isCompleted,
      notes: _notes,
    );

    // Kirim data kembali ke HomePage
    Navigator.pop(context, newActivity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Aktivitas Baru'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        // Menggunakan Form untuk kemudahan validasi di masa depan
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Nama Aktivitas (TextField)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nama Aktivitas',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.drive_file_rename_outline),
                ),
                onChanged: (value) {
                  setState(() {
                    _activityName = value;
                  });
                },
              ),
              const SizedBox(height: 16.0),

              // 2. Kategori Aktivitas (DropdownButtonFormField)
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Kategori Aktivitas',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                initialValue: _activityCategory,
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _activityCategory = newValue!;
                  });
                },
              ),
              const SizedBox(height: 24.0),

              // 3. Durasi (Jam) (Slider)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Durasi: ${_duration.toStringAsFixed(1)} Jam (1 - 8 jam)',
                    style: const TextStyle(fontSize: 16),
                  ),
                  Slider(
                    value: _duration,
                    min: 1.0,
                    max: 8.0,
                    divisions: 14, // Interval 0.5
                    label: _duration.toStringAsFixed(1),
                    onChanged: (double newValue) {
                      setState(() {
                        _duration = newValue;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8.0),

              // 4. Status Aktivitas (SwitchListTile)
              SwitchListTile(
                title: const Text('Status Aktivitas'),
                subtitle: Text(_isCompleted ? 'Sudah Selesai' : 'Belum Selesai'),
                value: _isCompleted,
                onChanged: (bool newValue) {
                  setState(() {
                    _isCompleted = newValue;
                  });
                },
                secondary: Icon(_isCompleted ? Icons.check_circle : Icons.pending),
              ),
              const SizedBox(height: 16.0),

              // 5. Catatan Tambahan (TextField multiline)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Opsional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.notes),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
                onChanged: (value) {
                  setState(() {
                    _notes = value;
                  });
                },
              ),
              const SizedBox(height: 32.0),

              // 6. Tombol Simpan (ElevatedButton)
              ElevatedButton.icon(
                onPressed: _saveActivity,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Aktivitas'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}