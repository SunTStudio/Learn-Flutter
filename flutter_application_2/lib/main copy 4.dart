import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(fontFamily: 'Oswald', primarySwatch: Colors.blue),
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
  bool lightOn = false;
  String? language;
  bool agree = false;
  // pakai controller
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Farm House Jogja",
                style: TextStyle(
                  fontFamily: "Oswald",
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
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
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(title: Text("Halo $_name"));
                        },
                      );
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: <Widget>[
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: "Isi ya",
                        labelText: "Masukan Nama!",
                        border: OutlineInputBorder(),
                        icon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text("Halo ${_nameController.text}"),
                            );
                          },
                        );
                      },
                      child: Text("Submit"),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: <Widget>[
                    Switch(
                      value: lightOn,
                      onChanged: (bool value) {
                        setState(() {
                          lightOn = value;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(lightOn ? "Light On" : "Light Off"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: <Widget>[
                    ListTile(
                      leading: Radio<String>(
                        value: 'Dart',
                        groupValue: language,
                        onChanged: (String? value) {
                          setState(() {
                            language = value;
                            showSnackbar();
                          });
                        },
                      ),
                      title: Text('Dart'),
                    ),
                    ListTile(
                      leading: Radio<String>(
                        value: 'Kotlin',
                        groupValue: language,
                        onChanged: (String? value) {
                          setState(() {
                            language = value;
                            showSnackbar();
                          });
                        },
                      ),
                      title: Text('Kotlin'),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: <Widget>[
                    ListTile(
                      leading: Checkbox(
                        value: agree,
                        onChanged: (bool? value) {
                          setState(() {
                            agree = value!;
                          });
                        },
                      ),
                      title: Text('Agree / Disagree'),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: <Widget>[
                  Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png',
                    width: 100,
                    height: 100,
                  ),
                  Image.asset('images/flutter.png', width: 100, height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected language: $language'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}
