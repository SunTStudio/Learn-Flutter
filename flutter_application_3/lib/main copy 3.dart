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
      body: GridView.count(
        primary: false,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[100],
            child: const Text("He'd have you all unravel at the"),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[200],
            child: const Text('Heed not the rabble'),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[300],
            child: const Text('Sound of screams but the'),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[400],
            child: const Text('Who scream'),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[500],
            child: const Text('Revolution is coming...'),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[600],
            child: const Text('Revolution, they...'),
          ),
        ],
      ),
    );
  }
}
