import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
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
      home: const HomePage(),
    );
  }
}

class Perhitungan {
  final double angka1;
  final double angka2;
  final String operasi;
  final double hasil;

  Perhitungan({
    required this.angka1,
    required this.angka2,
    required this.operasi,
    required this.hasil,
  });

  String get namaOperasi {
    if (operasi == '+') return 'penjumlahan';
    if (operasi == '-') return 'pengurangan';
    if (operasi == '×') return 'perkalian';
    return 'pembagian';
  }

  String get keterangan {
    return 'Hasil $namaOperasi antara $angka1 dan $angka2 adalah $hasil';
  }
}

class KalkulatorController extends GetxController {
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final RxList<Perhitungan> riwayat = <Perhitungan>[].obs;

  void hitung(String op) {
    if (!formKey.currentState!.validate()) return;
    final a = double.parse(angka1Controller.text.trim());
    final b = double.parse(angka2Controller.text.trim());
    if (op == '÷' && b == 0) {
      Get.snackbar(
        'Gagal',
        'Tidak dapat melakukan pembagian dengan nol',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    double hasil;
    if (op == '+') {
      hasil = a + b;
    } else if (op == '-') {
      hasil = a - b;
    } else if (op == '×') {
      hasil = a * b;
    } else {
      hasil = a / b;
    }
    riwayat.add(Perhitungan(angka1: a, angka2: b, operasi: op, hasil: hasil));
    Get.snackbar(
      'Berhasil',
      'Perhitungan berhasil dilakukan',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void hapus(int index) {
    riwayat.removeAt(index);
    Get.snackbar('Berhasil', 'Riwayat berhasil dihapus');
  }

  void hapusSemua() {
    riwayat.clear();
    Get.snackbar('Berhasil', 'Seluruh riwayat berhasil dihapus');
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(KalkulatorController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Kalkulator'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Form(
              key: c.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: c.angka1Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Angka pertama wajib diisi';
                      }
                      if (double.tryParse(v.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: c.angka2Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Angka kedua wajib diisi';
                      }
                      if (double.tryParse(v.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: ['+', '-', '×', '÷']
                  .map(
                    (op) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ElevatedButton(
                          onPressed: () => c.hitung(op),
                          child: Text(op),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                IconButton(
                  onPressed: c.hapusSemua,
                  icon: const Icon(Icons.delete_sweep),
                ),
              ],
            ),
            Expanded(
              child: Obx(() {
                if (c.riwayat.isEmpty) {
                  return const Center(child: Text('Belum ada data'));
                }
                return ListView.builder(
                  itemCount: c.riwayat.length,
                  itemBuilder: (context, index) {
                    final p = c.riwayat[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${p.angka1} ${p.operasi} ${p.angka2} = ${p.hasil}',
                        ),
                        trailing: IconButton(
                          onPressed: () => c.hapus(index),
                          icon: const Icon(Icons.delete),
                        ),
                        onTap: () => Get.to(() => DetailPage(index: index)),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final int index;

  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<KalkulatorController>();
    final p = c.riwayat[index];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Detail Perhitungan'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Angka Pertama : ${p.angka1}'),
                  const SizedBox(height: 8),
                  Text('Operasi : ${p.operasi}'),
                  const SizedBox(height: 8),
                  Text('Angka Kedua : ${p.angka2}'),
                  const SizedBox(height: 8),
                  Text('Hasil : ${p.hasil}'),
                  const Divider(),
                  Text(
                    p.keterangan,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}