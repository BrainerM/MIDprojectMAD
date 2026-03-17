import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Anggota Kelompok"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            "Tim Pengembang",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Anggota 1
          _buildMemberCard(
            nama: "Mundung, Brainer Keneth",
            nim: "105022310127",
            email: "s22310559@student.unklab.ac.id",
            iconColor: Colors.blue,
          ),

          // Anggota 2
          _buildMemberCard(
            nama: "Tumundo, Avrello",
            nim: "105022310150",
            email: "s22310668@student.unklab.ac.id",
            iconColor: Colors.green,
          ),

          // Anggota 3
          _buildMemberCard(
            nama: "Masikome, Maria",
            nim: "105012220002",
            email: "s22220011@student.unklab.ac.id",
            iconColor: Colors.orange,
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Kembali ke Beranda"),
          ),
        ],
      ),
    );
  }

  // Fungsi Helper untuk membuat Card Anggota (menggunakan Row, Column, Container, Padding)
  Widget _buildMemberCard({
    required String nama,
    required String nim,
    required String email,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: iconColor,
            child: const Icon(Icons.person, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text("NIM: $nim"),
              Text(
                "Email: $email",
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
