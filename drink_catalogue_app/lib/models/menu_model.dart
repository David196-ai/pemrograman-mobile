class Menu {
  String id;
  String name;
  int price;
  String imageUrl; // Kita ubah jadi imageUrl
  String category;

  Menu({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl, // Wajib diisi link gambar
    this.category = 'Juice',
  });
}