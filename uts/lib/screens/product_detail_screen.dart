// screens/product_detail_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';

// Map deskripsi tetap sama (nggak diubah)
final Map<String, String> productDescriptions = {
  "Acer Predator Helios 300":
      "Gaming laptop kelas berat dengan Intel Core i7-13700H, RTX 4070 8GB, layar 165Hz 16 inci QHD, RAM 32GB DDR5, SSD 1TB. Dilengkapi RGB keyboard 4-zone dan sistem pendingin AeroBlade 3D generasi ke-5.",
  "Lenovo LOQ 15 RTX 4060":
      "Laptop gaming entry-premium dengan Ryzen 7 7840HS, RTX 4060 8GB, layar 144Hz Full HD, RAM 16GB (upgradable), SSD 512GB. Desain minimalis cocok untuk gamer dan content creator pemula.",
  "Lenovo Legion 5 Pro":
      "Flagship gaming dengan Ryzen 9 7945HX, RTX 4070, layar 16 inci WQXGA 240Hz, 100% Adobe RGB, RAM 32GB, SSD 2TB. Sistem pendingin Coldfront 5.0 + vapor chamber.",
  "ASUS TUF Gaming F15":
      "Laptop tangguh standar militer MIL-STD-810H, Intel i7-13700H + RTX 4050, layar 144Hz anti-glare, keyboard RGB, baterai tahan lama.",
  "ASUS ROG Strix Scar 16":
      "Monster gaming tertinggi: Intel i9-13980HX, RTX 4090 16GB, layar Mini-LED 240Hz QHD+, AniMe Matrix, RAM 64GB DDR5, SSD 4TB RAID 0.",
  "Acer Nitro V15":
      "Pilihan hemat gamer: Intel i5-13420H, RTX 3050 6GB, layar 144Hz, RAM 16GB, SSD 512GB. Cocok untuk eSports dan tugas berat.",
  "iPhone 11 128GB":
      "iPhone klasik yang masih sangat worth it. Kamera dual 12MP Night Mode, chip A13 Bionic super kencang, baterai awet, tahan cipratan air IP68.",
  "iPhone 12 Pro Max":
      "Layar besar 6.7 inci, A14 Bionic, kamera Pro dengan LiDAR, hasil foto/video lebih detail. Desain premium, baterai tahan lama.",
  "Samsung S24 Ultra 512GB":
      "Flagship Android terbaik: Snapdragon 8 Gen 3, kamera 200MP + 100x zoom, layar Dynamic AMOLED 120Hz, S-Pen, AI Galaxy terbaru.",
  "iPhone 13 128GB":
      "Desain elegan, layar Super Retina XDR 6.1 inci, kamera ganda 12MP mode sinematik, chipset A15 Bionic hemat daya, baterai lebih awet, fast charging & MagSafe.",
  "iPhone 15 128GB":
      "iPhone terbaru dengan Dynamic Island, port USB-C, kamera 48MP, chip A16 Bionic, desain matte glass premium.",
  "Vivo X200 Pro":
      "Performa flagship, kamera profesional ZEISS, layar luas premium, chipset kencang, baterai besar + fast charging. Cocok untuk gaming & fotografi.",
  "TWS JETE OpenBuds":
      "True wireless earbuds driver 13mm, bass mantap, baterai 5 jam + case 25 jam, touch control, IPX4 sweatproof.",
  "Speaker JBL Flip 6":
      "Speaker portable legendaris: suara JBL Pro Sound, tahan air IP67, baterai 12 jam, bisa partyboost.",
  "Soundbar Polytron":
      "Suara jernih + bass kuat, cocok untuk TV & film. Koneksi Bluetooth, desain simpel, kualitas audio solid.",
  "Xiaomi TV Box S":
      "Ubah TV biasa jadi smart TV! Support 4K, Android TV, Google Assistant, Chromecast built-in.",
  "AC Sharp 1/2 PK":
      "Pendinginan cepat, hemat energi, fitur Plasmacluster bersihkan udara dari debu & bakteri. Nyaman & awet.",
  "Stop Kontak WiFi":
      "Stop kontak pintar bisa dikontrol lewat HP, timer, monitoring daya, aman & praktis untuk rumah modern.",
};

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final String description =
        productDescriptions[product.name] ??
        "Produk elektronik berkualitas tinggi dengan spesifikasi terbaik di kelasnya. Cocok untuk kebutuhan sehari-hari, gaming, kerja, atau hiburan.";

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
        title: const Text(
          "Detail Produk",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  product.imagePath,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                buildRating(product.rating),
                const SizedBox(width: 8),
                Text(
                  "${product.rating}",
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Text("Terjual 500+", style: TextStyle(color: Colors.grey[600])),
              ],
            ),
            const SizedBox(height: 16),

            Text(
              product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Text(
              formatRupiah(product.price),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6D28D9),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              "Deskripsi Produk",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[800],
                height: 1.6,
              ),
            ),
            const SizedBox(height: 32),

            // TOMBOL — SEKARANG SAMA WARNA BIRU-UNGU!
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: const Text("Keranjang"),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(
                        color: Color(0xFF6D28D9),
                        width: 2,
                      ),
                      foregroundColor: const Color(0xFF6D28D9),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "${product.name} ditambahkan ke keranjang!",
                          ),
                          backgroundColor: Colors.green,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(
                      "Beli Sekarang",
                      style: TextStyle(fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF6D28D9,
                      ), // WARNA SAMA KAYAK KERANJANG!
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
