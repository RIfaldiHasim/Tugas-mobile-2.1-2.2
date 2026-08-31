import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Data mahasiswa
Map<String, dynamic> mahasiswa = {
  'rifaldo hasim': [
    [85, 90, 78, 92, 88],
    2,
  ],
  'inousuke': [
    [55, 60, 58, 52, 45],
    4,
  ],
  'wedaan': [
    [70, 75, 68, 72, 80],
    2,
  ],
  'Dewi Lestari': [
    [90, 88, 85, 92, 87],
    1,
  ],
  'Rizky halil': [
    [65, 70, 60, 68, 62],
    3,
  ],
};

// Menghitung rata-rata
double hitungRataRata(List<int> nilai) {
  int total = 0;

  for (int n in nilai) {
    total += n;
  }

  return total / nilai.length;
}

// Menentukan grade
String tentukanGrade(double rataRata) {
  if (rataRata >= 80) return 'A';
  if (rataRata >= 70) return 'B';
  if (rataRata >= 60) return 'C';
  if (rataRata >= 50) return 'D';
  return 'E';
}

// Mengecek kelulusan
bool cekKelulusan({required double rataRata, required int absensi}) {
  return rataRata >= 60 && absensi <= 3;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Laporan Nilai Mahasiswa')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              '=== LAPORAN NILAI MAHASISWA ===',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ...mahasiswa.entries.map((data) {
              String nama = data.key;
              List<int> nilai = data.value[0];
              int absensi = data.value[1];

              double rata = hitungRataRata(nilai);
              String grade = tentukanGrade(rata);
              bool lulus = cekKelulusan(rataRata: rata, absensi: absensi);

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nama     : $nama'),
                      Text('Nilai    : $nilai'),
                      Text('Rata-rata: ${rata.toStringAsFixed(1)}'),
                      Text('Grade    : $grade'),
                      Text('Status   : ${lulus ? "LULUS" : "TIDAK LULUS"}'),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),

            const Text(
              '=== STATISTIK KELAS ===',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Builder(
              builder: (context) {
                List<int> semuaNilai = [];

                for (var data in mahasiswa.values) {
                  semuaNilai.addAll(data[0]);
                }

                int tertinggi = semuaNilai.reduce((a, b) => a > b ? a : b);

                int terendah = semuaNilai.reduce((a, b) => a < b ? a : b);

                double rataKelas =
                    semuaNilai.reduce((a, b) => a + b) / semuaNilai.length;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nilai Tertinggi : $tertinggi'),
                    Text('Nilai Terendah  : $terendah'),
                    Text('Rata-rata Kelas : ${rataKelas.toStringAsFixed(1)}'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
