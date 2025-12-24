// lib/activity_detail_page.dart

import 'package:flutter/material.dart';
import 'model/activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;

  // Constructor menerima objek Activity
  const ActivityDetailPage({super.key, required this.activity});

  // Fungsi untuk menampilkan dialog konfirmasi penghapusan
  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Hapus Aktivitas'),
          content: Text('Anda yakin ingin menghapus aktivitas "${activity.name}"?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(ctx); // Tutup dialog
              },
              child: const Text('Batal'),
            ),
            // Tombol Konfirmasi Hapus
            TextButton(
              onPressed: () {
                // 1. Tutup AlertDialog
                Navigator.pop(ctx);
                // 2. Pop ActivityDetailPage dan kirimkan 'true' sebagai hasil
                // yang akan di-catch oleh HomePage untuk penghapusan data.
                Navigator.pop(context, true);
              },
              style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 14, 10, 10)),
              child: const Text('Hapus', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aktivitas'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Nama Aktivitas (Heading)
                Text(
                  activity.name,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 52, 134, 56),
                  ),
                ),
                const Divider(height: 30),

                // Kategori
                _buildDetailRow(
                    'Kategori', activity.category, Icons.label_important),
                const SizedBox(height: 12),

                // Durasi
                _buildDetailRow(
                    'Durasi', activity.formattedDuration, Icons.timer),
                const SizedBox(height: 12),

                // Status
                _buildDetailRow(
                  'Status',
                  activity.statusText,
                  activity.isCompleted ? Icons.check_circle : Icons.pending,
                  color: activity.isCompleted ? Colors.green : const Color.fromARGB(255, 227, 204, 170),
                ),
                const SizedBox(height: 16),

                // Catatan Tambahan
                const Text(
                  'Catatan Tambahan:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(activity.notes.isNotEmpty ? activity.notes : '(Tidak ada catatan)'),
                ),
                const SizedBox(height: 30),

                // Tombol "Hapus Aktivitas"
                ElevatedButton.icon(
                  onPressed: () => _showDeleteConfirmation(context),
                  icon: const Icon(Icons.delete_forever),
                  label: const Text('Hapus Aktivitas'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 71, 158, 81),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 45),
                  ),
                ),
                const SizedBox(height: 8),

                // Tombol "Kembali"
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 45),
                    foregroundColor: const Color.fromARGB(255, 67, 174, 74),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pembantu untuk baris detail
  Widget _buildDetailRow(String label, String value, IconData icon, {Color color = Colors.black}) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
            ),
            Text(
              value,
              style: TextStyle(fontSize: 18, color: color),
            ),
          ],
        ),
      ],
    );
  }
}