import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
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
  String? valueData;
  String _name = "";
  String _email = "@email.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: <Widget>[
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Farm House Jogja",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Icon(Icons.calendar_month_outlined, color: Colors.grey),
                    Text("Open Everyday"),
                  ],
                ),
                Column(
                  children: <Widget>[
                    Icon(Icons.timelapse, color: Colors.grey),
                    Text("09:00 - 20:00"),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.monetization_on, color: Colors.grey),
                    Text("Rp 25.000"),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: Text(
              "$_name  di jalur utama Bandung-Lembang, Farm House menjadi objek wisata yang tidak pernah sepi pengunjung. Selain karena letaknya strategis, kawasan ini juga menghadirkan nuansa wisata khas Eropa. Semua itu diterapkan dalam bentuk spot swafoto Instagramable.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.blue),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FirstScreen()),
                );
              },
              child: Text("Submit", style: TextStyle(color: Colors.white)),
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: TextButton(
              onPressed: () {},
              child: Text("See Detail", style: TextStyle(color: Colors.blue)),
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: OutlinedButton(onPressed: () {}, child: Text("Exit")),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.volume_up),
              color: Colors.blue,
              tooltip: 'Increase volume by 10',
              onPressed: () {},
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: DropdownButton(
              items: <DropdownMenuItem<String>>[
                DropdownMenuItem<String>(
                  value: "value1",
                  child: Text("Value 1"),
                ),
                DropdownMenuItem<String>(
                  value: "value2",
                  child: Text("Value 2"),
                ),
                DropdownMenuItem<String>(
                  value: "value3",
                  child: Text("Value 3"),
                ),
              ],
              onChanged: (String? value) {
                setState(() {
                  valueData = value!;
                });
              },
              value: valueData,
              // hint kalo value kosong akan diisi hint ini
              hint: Text("Select a value"),
              icon: Icon(Icons.arrow_drop_down),
            ),
          ),
          // text input
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (String value) {
                setState(() {
                  _name = value;
                });
              },
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: TextField(
              onSubmitted: (String value) {
                setState(() {
                  _email = value;
                });
              },
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: <Widget>[
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Enter your name",
                    labelText: "Name",
                    border: OutlineInputBorder(),
                    icon: Icon(Icons.person),
                  ),
                  onChanged: (String value) {
                    setState(() {
                      _name = value;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: (){
                    showDialog(context: context, builder: (context){
                      return AlertDialog(
                        title: Text("Halo $_name"),
                      );
                    }
                    );
                  } , 
                  child: Text("Submit"), ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
