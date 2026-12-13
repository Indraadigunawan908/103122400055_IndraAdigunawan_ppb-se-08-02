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

class Penjumlahan {
  final int angka1;
  final int angka2;
  final int hasil;

  Penjumlahan({
    required this.angka1,
    required this.angka2,
    required this.hasil,
  });
}

class PenjumlahanController extends GetxController {
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final Rxn<Penjumlahan> data = Rxn<Penjumlahan>();
  final RxInt jumlahHitung = 0.obs;

  void hitung() {
    if (formKey.currentState!.validate()) {
      final a = int.parse(angka1Controller.text.trim());
      final b = int.parse(angka2Controller.text.trim());
      data.value = Penjumlahan(angka1: a, angka2: b, hasil: a + b);
      jumlahHitung.value++;
      Get.snackbar(
        'Berhasil',
        'Proses penjumlahan berhasil dilakukan ($a + $b = ${a + b})',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );
    }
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
    final c = Get.put(PenjumlahanController());
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator Penjumlahan')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: c.formKey,
          child: Column(
            children: [
              TextFormField(
                controller: c.angka1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Pertama',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Angka pertama tidak boleh kosong';
                  }
                  if (int.tryParse(v.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: c.angka2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Kedua',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Angka kedua tidak boleh kosong';
                  }
                  if (int.tryParse(v.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: c.hitung,
                  child: const Text('Jumlahkan'),
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  'Jumlah Perhitungan: ${c.jumlahHitung.value}',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 12),
              Obx(() {
                final d = c.data.value;
                return GestureDetector(
                  onTap: () => Get.to(() => const DetailPage()),
                  child: Text(
                    d == null
                        ? 'Belum ada data'
                        : 'Hasil: ${d.hasil} (Tekan untuk detail)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      color: d == null ? Colors.grey : Colors.blue,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<PenjumlahanController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Penjumlahan')),
      body: Center(
        child: Obx(() {
          final d = c.data.value;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (d == null)
                const Text('Belum ada data', style: TextStyle(fontSize: 16))
              else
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
                      Text('Angka Pertama : ${d.angka1}'),
                      const SizedBox(height: 8),
                      Text('Angka Kedua : ${d.angka2}'),
                      const Divider(),
                      Text(
                        'Hasil Penjumlahan : ${d.hasil}',
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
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
          );
        }),
      ),
    );
  }
}