import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: "Wisata Bandung", home: ListWisata());
  }
}

class ListWisata extends StatelessWidget {
  const ListWisata({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Wisata")),
      // Gunakan LayoutBuilder untuk mendapatkan constraints dari parent (Scaffold's body).
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          double maxWidth = constraints.maxWidth;

          // Hp (lebar layar kecil)
          if (maxWidth <= 600) {
            return ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) => const _WisataCard(),
            );
          }
          // Tablet (lebar layar menengah)
          else if (maxWidth <= 1200) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 kolom
                childAspectRatio:
                    3, // Sesuaikan rasio agar card tidak terlalu tinggi
              ),
              itemCount: 20,
              itemBuilder: (context, index) => const _WisataCard(),
            );
          }
          // Desktop (lebar layar besar)
          else {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 kolom
                childAspectRatio:
                    3, // Sesuaikan rasio agar card tidak terlalu tinggi
              ),
              itemCount: 20,
              itemBuilder: (context, index) => const _WisataCard(),
            );
          }
        },
      ),
    );
  }
}

class _WisataCard extends StatelessWidget {
  const _WisataCard();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const DetailScreen();
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          children: [
            Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_hL5TIEKhFON30s9zLPmma_wvsMRigmtNiw&s',
              height: 100,
              width: 120,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Farm House Lembang",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Bandung",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expedisi Wisata"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: <Widget>[
              Image.asset(
                'images/hero.jpg',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 10),
              const Text(
                "Farm House Jogja",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Column(
                    children: const <Widget>[
                      Icon(Icons.calendar_month_outlined, size: 30),
                      Text("Open Everyday"),
                    ],
                  ),
                  Column(
                    children: const <Widget>[
                      Icon(Icons.timelapse_sharp, size: 30),
                      Text("09:00 - 20:00"),
                    ],
                  ),
                  Column(
                    children: const <Widget>[
                      Icon(Icons.attach_money_outlined, size: 30),
                      Text("Rp 25.000"),
                    ],
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.all(26.0),
                child: Text(
                  "Wisata di jalur utama Bandung-Lembang, Farm House menjadi objek wisata yang tidak pernah sepi pengunjung. Selain karena letaknya strategis, kawasan ini juga menghadirkan nuansa wisata khas Eropa. Semua itu diterapkan dalam bentuk spot swafoto Instagramable.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Image.asset("images/hero.jpg"),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Image.asset("images/hero.jpg"),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Image.network(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_hL5TIEKhFON30s9zLPmma_wvsMRigmtNiw&s",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
