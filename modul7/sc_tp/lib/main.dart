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
      home: const MyHomePage(title: "Indra's Comic Books"),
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

  final List<Map<String, dynamic>> _komik = [
    {
      'judul': 'Boku no Hero Academia',
      'kategori': 'Manga',
      'deskripsi':
          'Manga shonen karya Kohei Horikoshi tentang Izuku Midoriya, anak tanpa kekuatan khusus yang bermimpi menjadi pahlawan hebat di dunia penuh manusia berkekuatan super.',
      'warna': Colors.yellow,
    },
    {
      'judul': 'Jujutsu Kaisen',
      'kategori': 'Manga',
      'deskripsi':
          'Manga shonen karya Gege Akutami tentang Yuji Itadori, pelajar SMA yang terseret ke dunia kutukan setelah menelan jari terkutuk milik Ryomen Sukuna.',
      'warna': Colors.blue,
    },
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
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Colors.blue,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _komik.length,
        itemBuilder: (context, index) {
          final item = _komik[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: item['warna']),
              title: Text(
                item['judul'],
                style: TextStyle(
                  color: item['warna'],
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HalamanDetail(data: item),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class HalamanDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const HalamanDetail({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: data['warna'],
        title: Text(data['judul']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              data['judul'],
              textAlign: TextAlign.center,
              style: TextStyle(
                color: data['warna'],
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data['kategori'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(data['deskripsi'], textAlign: TextAlign.justify),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('KEMBALI'),
            ),
          ],
        ),
      ),
    );
  }
}