import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

final PageController _pageController = PageController();
int _halaman = 0;

final List<Map<String, dynamic>> _pesan = [
{'nama': 'Vio', 'pesan': 'Hari Kamis tuh selalu punya vibe yang beda', 'jam': '07:45 AM', 'warna': Colors.pink},
{'nama': 'Tila', 'pesan': 'Lucu ya kamu', 'jam': '08:30 AM', 'warna': Colors.blue},
];

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
body: SafeArea(
child: PageView(
controller: _pageController,
onPageChanged: (index) {
setState(() {
_halaman = index;
});
},
children: [
Stack(
children: [
Positioned.fill(child: Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF90CAF9), Color(0xFFE3F2FD)])))),
const Align(alignment: Alignment.topCenter, child: Padding(padding: EdgeInsets.only(top: 16), child: Text('Beranda', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
Align(
alignment: Alignment.bottomCenter,
child: Container(
width: double.infinity,
height: 400,
padding: const EdgeInsets.all(16),
decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
child: const Column(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
Text('PPB MODUL 5!', style: TextStyle(color: Colors.blue, fontSize: 18, fontWeight: FontWeight.bold)),
Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Random Text 1'), Text('Random Text 2')]),
Text('Hari ini.', style: TextStyle(color: Colors.grey)),
],
),
),
),
],
),
Container(
decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFE3F2FD), Colors.white])),
child: Column(
children: [
const Padding(padding: EdgeInsets.all(16), child: Text('Pesan', style: TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold))),
Expanded(
child: ListView.builder(
padding: const EdgeInsets.symmetric(horizontal: 16),
itemCount: _pesan.length,
itemBuilder: (context, index) {
final p = _pesan[index];
return Card(
child: ListTile(
leading: CircleAvatar(backgroundColor: p['warna'], child: const Icon(Icons.message, color: Colors.white)),
title: Text(p['nama'], style: const TextStyle(fontWeight: FontWeight.bold)),
subtitle: Text(p['pesan'], maxLines: 1, overflow: TextOverflow.ellipsis),
trailing: Text(p['jam'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
),
);
},
),
),
],
),
),
Container(
padding: const EdgeInsets.all(16),
decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFE3F2FD), Colors.white])),
child: const Column(
children: [
Text('Form Biodata', style: TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold)),
SizedBox(height: 16),
TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.person_outline), hintText: 'Nama Lengkap', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))))),
SizedBox(height: 12),
TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.badge_outlined), hintText: 'NIM', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))))),
SizedBox(height: 12),
TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.school_outlined), hintText: 'Jurusan', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))))),
SizedBox(height: 12),
TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.cake_outlined), hintText: 'Umur', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))))),
],
),
),
],
),
),
bottomNavigationBar: BottomNavigationBar(
currentIndex: _halaman,
selectedItemColor: Colors.black,
unselectedItemColor: Colors.grey,
onTap: (index) {
_pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
},
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
],
),
    );
  }
}