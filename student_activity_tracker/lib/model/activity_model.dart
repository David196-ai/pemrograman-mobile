// lib/model/activity_model.dart

class Activity {
  String name;
  String category; // Pilihan: Belajar, Ibadah, Olahraga, Hiburan, Lainnya
  double duration; // Durasi dalam jam (1-8 jam)
  bool isCompleted; // Status: selesai / belum
  String notes; // Catatan tambahan (opsional)

  Activity({
    required this.name,
    required this.category,
    required this.duration,
    required this.isCompleted,
    this.notes = '',
  });

  // Metode untuk menampilkan durasi dan status dengan format yang bagus
  String get formattedDuration => '${duration.toStringAsFixed(1)} Jam';
  String get statusText => isCompleted ? 'Selesai' : 'Belum Selesai';
}