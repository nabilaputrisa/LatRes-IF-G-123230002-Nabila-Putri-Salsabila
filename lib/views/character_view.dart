import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/character_controller.dart';
import '../controllers/auth_controller.dart';
import 'character_detail_view.dart';
import 'spells_view.dart';

class CharacterView extends StatelessWidget {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    final characterController = Get.put(CharacterController());
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Characters'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authController.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (characterController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: characterController.characters.length,
          itemBuilder: (context, index) {
            final char = characterController.characters[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              color: const Color(0xFFF8F5FF),
              child: ListTile(
                // PERBAIKAN DI SINI: Menggunakan ClipRRect agar bentuknya bulat
                // dan Image.network agar parameter errorBuilder-nya berfungsi normal
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    24,
                  ), // Setengah dari lebar/tinggi agar bulat sempurna
                  child: Image.network(
                    char.image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (
                          BuildContext context,
                          Object error,
                          StackTrace? stackTrace,
                        ) {
                          // Tampilan pengganti jika link gambar rusak atau tidak ada internet
                          return Container(
                            width: 48,
                            height: 48,
                            color: Colors.grey[300],
                            child: const Icon(Icons.person, color: Colors.grey),
                          );
                        },
                  ),
                ),
                title: Text(
                  char.fullName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                subtitle: Text(char.hogwartsHouse),
                onTap: () => Get.to(() => CharacterDetailView(character: char)),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF3EFFF),
            minimumSize: const Size(double.infinity, 48),
          ),
          onPressed: () => Get.to(() => const SpellsView()),
          child: const Text(
            'Spells',
            style: TextStyle(color: Colors.deepPurple),
          ),
        ),
      ),
    );
  }
}
