import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Ekspedisi Wisata",
      theme: ThemeData(fontFamily: "Oswald"),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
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
              SizedBox.fromSize(size: Size(10, 10)),
              Text(
                "Farm House Jogja",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox.fromSize(size: Size(30, 30)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 30,
                        color: const Color.fromARGB(255, 37, 37, 37),
                      ),
                      Text("Open Everyday"),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Icon(
                        Icons.timelapse_sharp,
                        size: 30,
                        color: const Color.fromARGB(255, 37, 37, 37),
                      ),
                      Text("09:00 - 20:00"),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Icon(
                        Icons.attach_money_outlined,
                        size: 30,
                        color: const Color.fromARGB(255, 37, 37, 37),
                      ),
                      Text("Rp 25.000"),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(26.0),
                child: Text(
                  "Wisata di jalur utama Bandung-Lembang, Farm House menjadi objek wisata yang tidak pernah sepi pengunjung. Selain karena letaknya strategis, kawasan ini juga menghadirkan nuansa wisata khas Eropa. Semua itu diterapkan dalam bentuk spot swafoto Instagramable.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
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
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Image.network(
                      'https://media-cdn.tripadvisor.com/media/photo-s/0d/7c/59/70/farmhouse-lembang.jpg',
                    ),
                    Image.network(
                      'https://media-cdn.tripadvisor.com/media/photo-w/13/f0/22/f6/photo3jpg.jpg',
                    ),
                    Image.network(
                      'https://media-cdn.tripadvisor.com/media/photo-m/1280/16/a9/33/43/liburan-di-farmhouse.jpg',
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
