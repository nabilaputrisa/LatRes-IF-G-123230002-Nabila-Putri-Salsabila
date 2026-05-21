import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';

class CharacterController extends GetxController {
  var characters = <Character>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchCharacters();
    super.onInit();
  }

  void fetchCharacters() async {
    try {
      isLoading(true);
      var response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/characters'),
      ); // [cite: 11]
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        characters.value = data
            .map((json) => Character.fromJson(json))
            .toList();
      }
    } finally {
      isLoading(false);
    }
  }
}
