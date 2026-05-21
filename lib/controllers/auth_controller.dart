import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../views/login_view.dart';
import '../views/character_view.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  late SharedPreferences prefs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
  }

  void login(String username, String password) async {
    if (username == 'malfoy' && password == 'malfoy123') {
      await prefs.setBool('isLoggedIn', true);
      isLoggedIn.value = true;

      Get.offAll(() => const CharacterView());
      Get.snackbar(
        'Success!',
        'Welcome Back, $username!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } else {
      Get.snackbar(
        'Failed!',
        'Invalid Username or Password.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  void logout() async {
    await prefs.setBool('isLoggedIn', false);
    isLoggedIn.value = false;
    Get.offAll(() => const LoginView());
    Get.snackbar(
      'Success!',
      'Logged out successfully.',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }
}
