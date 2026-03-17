import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'about_page.dart';
import 'contact_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data dummy film
  final List<Map<String, String>> movies = const [
    {
      "title": "Interstellar",
      "desc":
          "Petualangan luar angkasa melintasi lubang cacing untuk menyelamatkan manusia.",
      "img": "assets/images/interstellar.jpg",
    },
    {
      "title": "Inception",
      "desc":
          "Seorang pencuri handal yang mencuri rahasia melalui alam bawah sadar.",
      "img": "assets/images/inception.jpg",
    },
    {
      "title": "The Dark Knight",
      "desc":
          "Kisah Batman yang berjuang melawan kekacauan yang diciptakan oleh Joker.",
      "img": "assets/images/dark_knight.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MyFilmGw"),
        actions: [
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.group),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ContactPage()),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ), // Jarak antar card diperbesar dikit
            elevation: 4, // Kasih efek bayangan biar cakep
            clipBehavior:
                Clip.antiAlias, // Biar sudut gambar ngikutin lengkungan Card
            child: InkWell(
              // InkWell ini fungsinya biar Card-nya bisa diklik kayak tombol
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      title: movies[index]['title']!,
                      desc: movies[index]['desc']!,
                      img: movies[index]['img']!,
                    ),
                  ),
                );
              },
              child: Row(
                // Pakai Row biar poster di kiri, teks di kanan
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // BAGIAN KIRI: POSTER FILM
                  Image.asset(
                    movies[index]['img']!,
                    width: 100, // <-- Ukuran lebar gambar diperbesar
                    height: 150, // <-- Ukuran tinggi gambar disesuaikan poster
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                          width: 100,
                          height: 150,
                          child: Icon(Icons.broken_image, size: 40),
                        ),
                  ),

                  // BAGIAN KANAN: TEKS JUDUL & KETERANGAN
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movies[index]['title']!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Klik untuk melihat detail dan sinopsis...",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
