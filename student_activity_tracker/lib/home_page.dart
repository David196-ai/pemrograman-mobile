// lib/home_page.dart

import 'package:flutter/material.dart';
import 'add_activity_page.dart';
import 'activity_detail_page.dart';
import 'model/activity_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Daftar untuk menyimpan semua aktivitas.
  // Dibuat 'final' karena kita hanya memanggil metode pada List (add, remove),
  // bukan mengganti objek List-nya itu sendiri.
  final List<Activity> _activities = []; 

  // Fungsi untuk navigasi ke halaman form dan menunggu hasilnya
  void _navigateToAddActivity() async {
    final newActivity = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddActivityPage()),
    );

    // Memastikan data yang dikembalikan tidak null (validasi sukses)
    if (newActivity != null && newActivity is Activity) {
      // Perbarui state dan tambahkan aktivitas baru ke daftar
      setState(() {
        _activities.add(newActivity);
      });
      // Berikan feedback interaksi
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Aktivitas baru berhasil ditambahkan!')),
        );
      }
    }
  }

  // Fungsi untuk menghapus aktivitas
  void _deleteActivity(int index) {
    setState(() {
      _activities.removeAt(index);
    });
    // Berikan feedback interaksi
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Aktivitas berhasil dihapus.')),
    );
  }

  // Fungsi untuk navigasi ke halaman detail
  void _navigateToDetail(activity, int index) async {
    // Navigasi ke detail, dan tunggu hasil (misalnya setelah penghapusan)
    final bool? isDeleted = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActivityDetailPage(activity: activity),
      ),
    );

    // Jika isDeleted dikembalikan (berarti aktivitas dihapus di detail page)
    if (isDeleted == true) {
      // Gunakan setState di sini untuk memastikan HomePage diperbarui
      _deleteActivity(index); // Hapus dari daftar lokal
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Activity Tracker'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: _activities.isEmpty
          ? const Center(
              child: Text(
                'Belum ada aktivitas yang dicatat.\nTekan tombol + untuk menambah!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 11, 7, 7)),
              ),
            )
          // Menggunakan ListView.builder untuk menampilkan daftar aktivitas
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _activities.length,
              itemBuilder: (context, index) {
                final activity = _activities[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4.0),
                  child: ListTile(
                    // Ketika item ditekan, navigasi ke halaman detail
                    onTap: () => _navigateToDetail(activity, index),
                    leading: Icon(
                      activity.isCompleted ? Icons.check_circle : Icons.pending,
                      color: activity.isCompleted ? const Color.fromARGB(255, 32, 142, 49) : const Color.fromARGB(255, 227, 225, 187),
                    ),
                    title: Text(
                      activity.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('Kategori: ${activity.category}'),
                        Text('Durasi: ${activity.formattedDuration}'),
                      ],
                    ),
                    trailing: Chip(
                      label: Text(activity.statusText),
                      backgroundColor: activity.isCompleted
                          ? const Color.fromARGB(255, 33, 83, 35)
                          : const Color.fromARGB(255, 225, 223, 165),
                      labelStyle: TextStyle(
                        color: activity.isCompleted ? const Color.fromARGB(255, 32, 142, 49) : const Color.fromARGB(255, 4, 3, 3),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
      // Tombol ➕ "Tambah Aktivitas Baru"
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddActivity,
        tooltip: 'Tambah Aktivitas Baru',
        child: const Icon(Icons.add),
      ),
    );
  }
}