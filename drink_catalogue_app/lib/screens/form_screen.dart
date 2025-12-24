import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/menu_model.dart';
import '../providers/menu_provider.dart';

class FormScreen extends StatefulWidget {
  final Menu? menu;

  const FormScreen({super.key, this.menu});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late int _price;

  @override
  void initState() {
    super.initState();
    _name = widget.menu?.name ?? '';
    _price = widget.menu?.price ?? 0;
  }

  // --- LOGIKA PINTAR UNTUK MEMILIH GAMBAR ---
  String _getImageByName(String drinkName) {
    String lowerName = drinkName.toLowerCase(); // Ubah jadi huruf kecil semua biar mudah dicek

    if (lowerName.contains('alpukat')) {
      return 'https://cdn.pixabay.com/photo/2017/08/25/11/49/smoothie-2680193_640.jpg';
    } else if (lowerName.contains('melon')) {
      return 'https://cdn.pixabay.com/photo/2016/07/22/16/00/smoothie-1535178_640.jpg';
    } else if (lowerName.contains('mangga')) {
      return 'https://cdn.pixabay.com/photo/2016/08/23/15/51/smoothie-1614660_640.jpg';
    } else if (lowerName.contains('stroberi') || lowerName.contains('strawberry')) {
      return 'https://cdn.pixabay.com/photo/2018/04/24/14/06/smoothie-3347098_640.jpg'; // Merah muda
    } else if (lowerName.contains('jeruk') || lowerName.contains('orange')) {
      return 'https://cdn.pixabay.com/photo/2016/08/23/15/51/smoothie-1614660_640.jpg'; // Kuning/Oranye
    } else if (lowerName.contains('naga') || lowerName.contains('dragon')) {
      return 'https://cdn.pixabay.com/photo/2017/01/09/01/50/smoothie-1964147_640.jpg'; // Ungu/Merah
    } else if (lowerName.contains('coklat') || lowerName.contains('choco')) {
      return 'https://cdn.pixabay.com/photo/2016/11/22/19/13/chocolate-1850125_640.jpg'; // Coklat
    } else {
      // Default (Gambar Minuman Umum kalau tidak dikenal)
      return 'https://cdn.pixabay.com/photo/2019/08/13/05/29/juice-4402636_640.jpg';
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final provider = Provider.of<MenuProvider>(context, listen: false);

      if (widget.menu == null) {
        // --- LOGIKA CREATE ---
        // Kita panggil fungsi pintar tadi di sini
        String autoImage = _getImageByName(_name);

        provider.addMenu(Menu(
          id: DateTime.now().toString(),
          name: _name,
          price: _price,
          imageUrl: autoImage, // Gambar otomatis sesuai nama!
        ));
      } else {
        // --- LOGIKA UPDATE ---
        provider.updateMenu(
          widget.menu!.id,
          Menu(
            id: widget.menu!.id,
            name: _name,
            price: _price,
            imageUrl: widget.menu!.imageUrl, // Gambar lama tetap
          ),
        );
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.menu == null ? "Tambah Menu Baru" : "Edit Menu"),
        backgroundColor: const Color(0xFF8FBC8F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(
                  labelText: 'Nama Minuman',
                  hintText: 'Contoh: Jus Naga, Jus Stroberi...',
                ),
                validator: (val) => val!.isEmpty ? 'Nama harus diisi' : null,
                onSaved: (val) => _name = val!,
              ),
              TextFormField(
                initialValue: _price == 0 ? '' : _price.toString(),
                decoration: const InputDecoration(labelText: 'Harga'),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? 'Harga harus diisi' : null,
                onSaved: (val) => _price = int.parse(val!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8FBC8F)),
                onPressed: _saveForm,
                child: Text(widget.menu == null ? "Simpan Menu" : "Update Menu"),
              )
            ],
          ),
        ),
      ),
    );
  }
}