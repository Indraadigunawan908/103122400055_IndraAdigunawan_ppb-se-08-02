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
      home: const MyHomePage(title: 'Jurnal ListView + FAB'),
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

  final List<Map<String, dynamic>> _data = [];
  final TextEditingController _nama = TextEditingController();
  final TextEditingController _platform = TextEditingController();
  final TextEditingController _lang = TextEditingController();

  @override
  void dispose() {
    _nama.dispose();
    _platform.dispose();
    _lang.dispose();
    super.dispose();
  }

  void _tambah() {
    DateTime? tanggal;
    Color? warna;
    _nama.clear();
    _platform.clear();
    _lang.clear();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            return AlertDialog(
              title: const Text('Add New Tech'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _nama,
                      decoration: const InputDecoration(labelText: 'Tech Name'),
                    ),
                    TextField(
                      controller: _platform,
                      decoration: const InputDecoration(labelText: 'Platform'),
                    ),
                    TextField(
                      controller: _lang,
                      decoration: const InputDecoration(labelText: 'Lang'),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          tanggal == null
                              ? 'No date selected'
                              : "${tanggal!.day.toString().padLeft(2, "0")}/${tanggal!.month.toString().padLeft(2, "0")}/${tanggal!.year}",
                        ),
                        OutlinedButton(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setDialog(() {
                                tanggal = picked;
                              });
                            }
                          },
                          child: const Text('Select Date'),
                        ),
                      ],
                    ),
                    DropdownButton<Color>(
                      isExpanded: true,
                      hint: const Text('Choose Color'),
                      value: warna,
                      items: const [
                        DropdownMenuItem(value: Colors.blue, child: Text('Blue')),
                        DropdownMenuItem(value: Colors.red, child: Text('Red')),
                        DropdownMenuItem(value: Colors.green, child: Text('Green')),
                      ],
                      onChanged: (v) {
                        setDialog(() {
                          warna = v;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _data.add({
                        'nama': _nama.text,
                        'platform': _platform.text,
                        'lang': _lang.text,
                        'tanggal': tanggal == null
                            ? '-'
                            : "${tanggal!.day.toString().padLeft(2, "0")}/${tanggal!.month.toString().padLeft(2, "0")}/${tanggal!.year}",
                        'warna': warna ?? Colors.blue,
                      });
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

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
        itemCount: _data.length,
        itemBuilder: (context, index) {
          final item = _data[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: item['warna']),
              title: Text(item['nama']),
              subtitle: Text(
                '${item['platform']} - ${item['lang']}\nDate: ${item['tanggal']}',
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('FAB Clicked'),
              action: SnackBarAction(label: 'Add', onPressed: _tambah),
            ),
          );
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}