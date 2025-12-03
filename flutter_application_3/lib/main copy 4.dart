import 'package:flutter/material.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Expanded Learn",
      home: ExpandedFlexiblePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// class ExpandedPage extends StatefulWidget {
//   const ExpandedPage({super.key});

//   @override
//   State<ExpandedPage> createState() => _ExpandedPageState();
// }

// class _ExpandedPageState extends State<ExpandedPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Expanded Learn")),
//       body: Container(
//         child: Column(
//           children: [
//             Expanded(flex: 2, child: Container(color: Colors.red)),
//             Expanded(child: Container(color: Colors.orange)),
//             Expanded(child: Container(color: Colors.blue)),
//             Expanded(child: Container(color: Colors.green)),
//             Expanded(child: Container(color: Colors.yellow)),
//             Expanded(child: Container(color: Colors.purple)),
//             Expanded(child: Container(color: Colors.pink)),
//             Expanded(child: Container(color: Colors.grey)),
//           ],
//         ),
//       ),
//     );
//   }
// }

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(children: const [ExpandedWidget(), FlexibleWidget()]),
            Row(children: const [ExpandedWidget(), ExpandedWidget()]),
            Row(children: const [FlexibleWidget(), FlexibleWidget()]),
            Row(children: const [FlexibleWidget(), ExpandedWidget()]),
          ],
        ),
      ),
    );
  }
}

class ExpandedWidget extends StatelessWidget {
  const ExpandedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.teal,
          border: Border.all(color: Colors.white),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Expanded',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
      ),
    );
  }
}

class FlexibleWidget extends StatelessWidget {
  const FlexibleWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.tealAccent,
          border: Border.all(color: Colors.white),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Flexible',
            style: TextStyle(color: Colors.teal, fontSize: 24),
          ),
        ),
      ),
    );
  }
}
