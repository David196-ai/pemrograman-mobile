import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../providers/menu_provider.dart';
import '../models/menu_model.dart';
import 'form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuData = Provider.of<MenuProvider>(context);
    final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 80,
            color: const Color(0xFFC1D8C3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    "Kedai Wandiere",
                    style: GoogleFonts.sacramento(fontSize: 40, fontWeight: FontWeight.bold, color: const Color(0xFF4F6F52)),
                  ),
                ),
                const SizedBox(height: 20),
                const Icon(Icons.eco, color: Color(0xFF4F6F52)),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  title: Text("MENU JUS SEGAR", style: GoogleFonts.poppins(color: const Color(0xFF4F6F52), fontWeight: FontWeight.bold)),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.add_circle, color: Color(0xFF4F6F52), size: 30),
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => const FormScreen())),
                    )
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) {
                        final menu = menuData.items[i];
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5, spreadRadius: 2)],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                                  child: _buildImage(menu.imageUrl), // Memanggil fungsi pendeteksi gambar
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(menu.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
                                    Text(currency.format(menu.price), style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => FormScreen(menu: menu))),
                                          child: const Icon(Icons.edit, size: 20, color: Colors.orange),
                                        ),
                                        const SizedBox(width: 15),
                                        InkWell(
                                          onTap: () => menuData.deleteMenu(menu.id),
                                          child: const Icon(Icons.delete, size: 20, color: Colors.red),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: menuData.items.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi Logika Penampil Gambar
  Widget _buildImage(String url) {
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) => _errorIcon(),
      );
    } else {
      return Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) => _errorIcon(),
      );
    }
  }

  Widget _errorIcon() {
    return Container(
      color: Colors.grey[200],
      child: const Center(child: Icon(Icons.broken_image, color: Colors.red, size: 40)),
    );
  }
}