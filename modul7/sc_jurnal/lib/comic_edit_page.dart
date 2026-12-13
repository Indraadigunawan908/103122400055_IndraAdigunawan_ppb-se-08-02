import 'package:flutter/material.dart';

class ComicEditPage extends StatefulWidget {
  final Map<String, String> comic;

  const ComicEditPage({super.key, required this.comic});

  @override
  State<ComicEditPage> createState() => _ComicEditPageState();
}

class _ComicEditPageState extends State<ComicEditPage> {
  late TextEditingController _judul;
  late TextEditingController _deskripsi;
  late String _kategori;
  final List<String> _daftarKategori = ['Manga', 'Action', 'Fantasy'];

  @override
  void initState() {
    super.initState();
    _judul = TextEditingController(text: widget.comic['judul']);
    _deskripsi = TextEditingController(text: widget.comic['deskripsi']);
    _kategori = widget.comic['kategori']!;
  }

  @override
  void dispose() {
    _judul.dispose();
    _deskripsi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Ubah Komik'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _judul,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _deskripsi,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _kategori,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: _daftarKategori
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _kategori = v!;
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  'judul': _judul.text,
                  'deskripsi': _deskripsi.text,
                  'kategori': _kategori,
                });
              },
              child: const Text('Perbarui'),
            ),
          ],
        ),
      ),
    );
  }
}