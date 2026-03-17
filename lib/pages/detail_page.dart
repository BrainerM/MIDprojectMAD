import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String title, desc, img;
  const DetailPage({
    super.key,
    required this.title,
    required this.desc,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      // TAMBAHAN: SingleChildScrollView biar layar bisa digulir kalau teks/gambarnya panjang
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              img,
              width: double.infinity,
              height: 600,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 600,
                child: Center(child: Icon(Icons.broken_image, size: 50)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(desc, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Kembali"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
