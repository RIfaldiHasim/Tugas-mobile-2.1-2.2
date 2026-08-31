import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

List<Map<String, dynamic>> buku = [
  {
    'judul': 'Laskar Pelangi',
    'pengarang': 'Andrea Hirata',
    'tahun': 2005,
    'rating': 4.8,
    'tersedia': true,
    'genre': 'Novel',
  },
  {
    'judul': 'Bumi',
    'pengarang': 'Tere Liye',
    'tahun': 2014,
    'rating': 4.5,
    'tersedia': true,
    'genre': 'Fantasi',
  },
  {
    'judul': 'Negeri 5 Menara',
    'pengarang': 'Ahmad Fuadi',
    'tahun': 2009,
    'rating': 4.2,
    'tersedia': false,
    'genre': 'Novel',
  },
  {
    'judul': 'Filosofi Teras',
    'pengarang': 'Henry Manampiring',
    'tahun': 2018,
    'rating': 4.6,
    'tersedia': true,
    'genre': 'Psikologi',
  },
  {
    'judul': 'Atomic Habits',
    'pengarang': 'James Clear',
    'tahun': 2018,
    'rating': 4.9,
    'tersedia': false,
    'genre': 'Motivasi',
  },
  {
    'judul': 'Dilan 1990',
    'pengarang': 'Pidi Baiq',
    'tahun': 2014,
    'rating': 3.8,
    'tersedia': true,
    'genre': 'Romantis',
  },
];

String kategoriRating(double r) {
  if (r >= 4.5)
    return 'Sangat Baik';
  else if (r >= 3.5)
    return 'Baik';
  return 'Cukup';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const Home());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.library_books, size: 80, color: Colors.blue),
            const Text(
              'PERPUSTAKAAN MINI',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DaftarBuku()),
              ),
              child: const Text('MASUK'),
            ),
          ],
        ),
      ),
    );
  }
}

class DaftarBuku extends StatefulWidget {
  const DaftarBuku({super.key});

  @override
  State<DaftarBuku> createState() => _DaftarBukuState();
}

class _DaftarBukuState extends State<DaftarBuku> {
  String cari = '';

  @override
  Widget build(BuildContext context) {
    Set<String> genre = buku.map((b) => b['genre'] as String).toSet();

    var hasil = buku
        .where(
          (b) =>
              b['judul'].toString().toLowerCase().contains(cari.toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Katalog Buku',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: (v) => setState(() => cari = v),
              decoration: const InputDecoration(
                hintText: 'Cari judul buku',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Wrap(children: genre.map((g) => Chip(label: Text(g))).toList()),

          Expanded(
            child: ListView.builder(
              itemCount: hasil.length,
              itemBuilder: (context, i) {
                var b = hasil[i];

                return Card(
                  color: Colors.white,
                  child: ListTile(
                    title: Text(
                      b['judul'],
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${b['pengarang']} | ${b['tahun']} | '
                      'Rating: ${b['rating']} (${kategoriRating(b['rating'])})\n'
                      '${b['tersedia'] ? "Tersedia" : "Dipinjam"}',
                      style: TextStyle(
                        color: b['tersedia'] ? Colors.green : Colors.red,
                      ),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Detail(buku: b)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Detail extends StatefulWidget {
  final Map<String, dynamic> buku;

  const Detail({super.key, required this.buku});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  String? catatanPeminjam;

  @override
  Widget build(BuildContext context) {
    var b = widget.buku;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detail Buku', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              b['judul'],
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text('Pengarang: ${b['pengarang']}'),
            Text('Tahun: ${b['tahun']}'),
            Text('Rating: ${b['rating']}'),
            Text('Kategori: ${kategoriRating(b['rating'])}'),
            Text(b['tersedia'] ? 'Tersedia' : 'Dipinjam'),
            const SizedBox(height: 20),
            const Text('Catatan Peminjam:'),
            Text(catatanPeminjam ?? '(Tidak ada catatan)'),
          ],
        ),
      ),
    );
  }
}
