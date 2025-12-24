import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class MenuProvider with ChangeNotifier {
  List<Menu> _items = [
    Menu(
      id: '1', 
      name: 'Jus Alpukat', 
      price: 20000, 
      imageUrl: 'assets/images/jus-alpukat-tanpa-blender.webp' // Sesuaikan ekstensi asli
    ),
    Menu(
      id: '2', 
      name: 'Jus Melon', 
      price: 20000, 
      imageUrl: 'assets/images/10-manfaat-jus-melon-untuk-kesehatan-tubuh.jpg'
    ),
    Menu(
      id: '3', 
      name: 'Jus Mangga', 
      price: 15000, 
      imageUrl: 'assets/images/OIP.jpeg' // Hilangkan .jpg tambahan
    ),
    Menu(
      id: '4', 
      name: 'Sup Buah', 
      price: 25000, 
      category: 'Dessert', 
      imageUrl: 'assets/images/OIP (1).jpeg'
    ),
  ];

  List<Menu> get items => _items;

  void addMenu(Menu menu) {
    _items.add(menu);
    notifyListeners();
  }

  void updateMenu(String id, Menu newMenu) {
    final index = _items.indexWhere((element) => element.id == id);
    if (index >= 0) {
      _items[index] = newMenu;
      notifyListeners();
    }
  }

  void deleteMenu(String id) {
    _items.removeWhere((element) => element.id == id);
    notifyListeners();
  }
}