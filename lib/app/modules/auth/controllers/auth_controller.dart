import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool isLoginMode = true.obs;
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxString name = ''.obs;

  void toggleMode() {
    isLoginMode.value = !isLoginMode.value;
    // Réinitialiser les champs
    email.value = '';
    password.value = '';
    confirmPassword.value = '';
    name.value = '';
  }

  void setEmail(String value) {
    email.value = value;
  }

  void setPassword(String value) {
    password.value = value;
  }

  void setConfirmPassword(String value) {
    confirmPassword.value = value;
  }

  void setName(String value) {
    name.value = value;
  }

  bool get canSubmit {
    if (isLoginMode.value) {
      return email.value.isNotEmpty && password.value.isNotEmpty;
    } else {
      return email.value.isNotEmpty && 
             password.value.isNotEmpty && 
             confirmPassword.value.isNotEmpty && 
             name.value.isNotEmpty &&
             password.value == confirmPassword.value;
    }
  }

  void login() {
    if (!canSubmit) {
      Get.snackbar(
        'Erreur',
        'Veuillez remplir tous les champs',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE74C3C),
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    
    // Simuler une connexion
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        'Succès',
        'Connexion réussie !',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF00B894),
        colorText: Colors.white,
      );
      
      // Navigation vers la page d'accueil
      Get.offAllNamed('/home');
    });
  }

  void register() {
    if (!canSubmit) {
      Get.snackbar(
        'Erreur',
        'Veuillez remplir tous les champs et vérifier que les mots de passe correspondent',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE74C3C),
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    
    // Simuler une inscription
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        'Succès',
        'Inscription réussie !',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF00B894),
        colorText: Colors.white,
      );
      
      // Navigation vers la page d'accueil
      Get.offAllNamed('/home');
    });
  }

  void submit() {
    if (isLoginMode.value) {
      login();
    } else {
      register();
    }
  }
}
