import 'package:flutter/material.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Expanded Learn",
      home: ResponsivePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // `MediaQuery.of(context)` adalah cara paling umum untuk mendapatkan informasi
    // tentang media (layar) saat ini. Ini adalah kunci utama untuk membuat UI yang responsif.
    // Widget yang menggunakan ini akan secara otomatis diperbarui (rebuild) ketika
    // properti media berubah (misalnya, saat pengguna memutar ponsel).

    // Mengambil ukuran layar (lebar dan tinggi) dalam satuan logical pixels.
    Size screenSize = MediaQuery.of(context).size;

    // Mengambil orientasi layar saat ini, apakah 'portrait' (berdiri) atau 'landscape' (tidur).
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: Colors.blueGrey,
      // `Column` digunakan untuk menyusun widget secara vertikal.
      body: Column(
        // `mainAxisAlignment` dan `crossAxisAlignment` digunakan untuk menata posisi children.
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Menampilkan lebar layar yang didapat dari `screenSize.width`.
          // `.toStringAsFixed(2)` digunakan untuk memformat angka menjadi string dengan 2 angka desimal.
          Text(
            'Screen width: ${screenSize.width.toStringAsFixed(2)}',
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          // Menampilkan orientasi layar saat ini.
          // Nilai ini akan otomatis berubah antara 'Orientation.portrait' dan 'Orientation.landscape'.
          Text(
            'Orientation: $orientation',
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// `ResponsivePage` adalah StatelessWidget yang akan menampilkan layout berbeda
// tergantung pada ukuran yang tersedia untuknya.
class ResponsivePage extends StatelessWidget {
  const ResponsivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Responsive Learn")),
      // 1. Menggunakan LayoutBuilder
      // `LayoutBuilder` adalah widget yang "membangun" child-nya berdasarkan
      // batasan (constraints) dari widget induknya. Ini adalah alat yang sangat
      // kuat untuk membuat komponen yang responsif.
      body: LayoutBuilder(
        // 2. Properti `builder`
        // `builder` adalah sebuah fungsi yang akan dipanggil oleh Flutter setiap kali
        // `LayoutBuilder` perlu menggambar child-nya. Fungsi ini memberikan dua argumen:
        // `context` dan `constraints`.
        // `constraints` adalah objek yang berisi informasi tentang lebar dan tinggi
        // maksimum/minimum yang diizinkan untuk widget ini.
        builder: (BuildContext context, BoxConstraints constraints) {
          // 3. Logika Responsif
          // Di sinilah "keajaiban" terjadi. Kita menggunakan serangkaian `if-else`
          // untuk memeriksa `constraints.maxWidth` (lebar maksimum yang tersedia).

          // Jika lebar kurang dari 600 (cocok untuk layar ponsel dalam mode portrait).
          if (constraints.maxWidth < 600) {
            // Kembalikan sebuah `ListView`, yang menampilkan item secara vertikal.
            return ListView(children: _generateContainers());
            // Jika tidak, periksa apakah lebar kurang dari 900 (cocok untuk tablet kecil atau ponsel landscape).
          } else if (constraints.maxWidth < 900) {
            // Kembalikan sebuah `GridView` dengan 2 kolom.
            return GridView.count(
              crossAxisCount: 2, // Menentukan jumlah kolom.
              children: _generateContainers(),
            );
            // Jika tidak, periksa apakah lebar kurang dari 1200 (cocok untuk tablet besar).
          } else if (constraints.maxWidth < 1200) {
            // Kembalikan sebuah `GridView` dengan 3 kolom.
            return GridView.count(
              crossAxisCount: 3,
              children: _generateContainers(),
            );
            // Jika semua kondisi di atas tidak terpenuhi (artinya lebar >= 1200, cocok untuk layar desktop/web).
          } else {
            // Kembalikan sebuah `GridView` dengan 4 kolom.
            return GridView.count(
              crossAxisCount: 4,
              children: _generateContainers(),
            );
          }
        },
      ),
    );
  }

  // Ini adalah fungsi bantuan (helper function) untuk menghasilkan daftar (List)
  // berisi 20 widget `Container` sebagai data contoh untuk ditampilkan.
  List<Widget> _generateContainers() {
    return List<Widget>.generate(20, (index) {
      return Container(
        margin: const EdgeInsets.all(8),
        color: Colors.blueGrey,
        height: 200,
      );
    });
  }
}
