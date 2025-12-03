import 'package:flutter/material.dart';

// Fungsi `main` adalah titik masuk utama dari setiap aplikasi Flutter.
// `runApp` akan menjalankan aplikasi dengan widget yang diberikan sebagai root/akar.
void main() {
  runApp(const MainApp());
}

// `MainApp` adalah widget utama aplikasi Anda.
// Ini adalah `StatelessWidget` karena tidak akan berubah seiring waktu.
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // `MaterialApp` adalah widget yang membungkus sejumlah widget yang umum
    // digunakan dalam Material Design.
    // `home` adalah widget yang akan ditampilkan pertama kali saat aplikasi dibuka.
    return const MaterialApp(title: "List View Learn", home: ListViewPage());
  }
}

// `ListViewPage` adalah `StatefulWidget`. Ini berarti UI-nya dapat berubah
// sebagai respons terhadap interaksi pengguna atau data yang masuk.
class ListViewPage extends StatefulWidget {
  const ListViewPage({super.key});

  // `createState` membuat objek State yang terkait dengan StatefulWidget ini.
  // Logika dan state (data) dari widget ini akan dikelola di dalam kelas `_ListViewPageState`.
  @override
  State<ListViewPage> createState() => _ListViewPageState();
}

// Ini adalah kelas State untuk `ListViewPage`. Tanda underscore `_` di awal nama
// membuatnya menjadi kelas privat (hanya bisa diakses di dalam file ini).
class _ListViewPageState extends State<ListViewPage> {
  // `final List<int> numberList` mendeklarasikan sebuah daftar (List) integer.
  // Ini adalah sumber data yang akan kita tampilkan di dalam ListView.
  // `final` berarti list ini tidak akan di-assign ulang, tetapi isinya masih bisa diubah.
  final List<int> numberList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  @override
  Widget build(BuildContext context) {
    // `Scaffold` menyediakan struktur tata letak visual dasar untuk aplikasi Material Design.
    return Scaffold(
      // `AppBar` adalah bilah judul yang biasanya muncul di bagian atas layar.
      appBar: AppBar(title: const Text("List View Learn")),
      // `body` adalah konten utama dari Scaffold.
      // `ListView` adalah widget yang menampilkan item-itemnya dalam daftar yang bisa digulir.
      body: ListView(
        // Properti `children` membutuhkan sebuah `List` dari `Widget`.
        // Semua widget di dalam list ini akan ditampilkan secara berurutan di dalam ListView.
        children: numberList.map((number) {
          // `.map()` adalah sebuah fungsi pada List yang akan mengubah setiap elemen di dalamnya.
          // Di sini, untuk setiap `number` di dalam `numberList`, kita akan `return` (mengembalikan)
          // sebuah widget `Container`.
          return Container(
            height: 250,
            decoration: BoxDecoration(
              color: Colors.grey,
              border: Border.all(color: Colors.black),
            ),
            child: Center(
              child: Text("$number", style: const TextStyle(fontSize: 50)),
            ),
          );
        }).toList(), // Hasil dari `.map()` adalah sebuah `Iterable`, bukan `List`.
        // Properti `children` dari ListView memerlukan sebuah `List<Widget>`.
        // Oleh karena itu, kita harus memanggil `.toList()` untuk mengubah
        // `Iterable<Container>` yang dihasilkan oleh `.map()` menjadi sebuah `List<Container>`
        // yang valid untuk digunakan oleh `children`.
      ),
    );
  }
}
