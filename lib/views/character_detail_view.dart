import 'package:flutter/material.dart';
import '../models/character_model.dart';

class CharacterDetailView extends StatelessWidget {
  final Character character;

  const CharacterDetailView({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          character.fullName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Menampilkan Foto Karakter Berukuran Besar (Aman & Bebas Eror)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  character.image,
                  height: 320,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return Container(
                          height: 320,
                          width: double.infinity,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(
                              Icons.person,
                              size: 100,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Card untuk Menampilkan Semua Property Data Karakter
            Card(
              elevation: 2,
              color: const Color(0xFFF8F5FF), // Warna keunguan pastel tipis
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    _buildDetailTile(
                      icon: Icons.badge,
                      label: 'Full Name',
                      value: character.fullName,
                    ),
                    const Divider(height: 1, indent: 50),
                    _buildDetailTile(
                      icon: Icons.face,
                      label: 'Nickname',
                      value: character.nickname,
                    ),
                    const Divider(height: 1, indent: 50),
                    _buildDetailTile(
                      icon: Icons.gite,
                      label: 'Hogwarts House',
                      value: character.hogwartsHouse,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget agar kode tile detail lebih bersih dan rapi
  Widget _buildDetailTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.black54,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        value.isEmpty ? '-' : value,
        style: const TextStyle(
          fontSize: 16,
          color:
              Colors.black, // Sudah diperbaiki dari blackDE menjadi black biasa
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
