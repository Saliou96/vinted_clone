import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SellController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString selectedCategory = ''.obs;
  final RxString selectedCondition = ''.obs;
  final RxDouble price = 0.0.obs;
  final RxString title = ''.obs;
  final RxString description = ''.obs;
  final RxList<String> images = <String>[].obs;

  final List<String> categories = [
    'Vêtements',
    'Chaussures',
    'Accessoires',
    'Électronique',
    'Livres',
    'Sport',
    'Beauté',
    'Maison',
  ];

  final List<String> conditions = [
    'Neuf avec étiquette',
    'Neuf sans étiquette',
    'Très bon état',
    'Bon état',
    'Satisfaisant',
  ];

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  void setCondition(String condition) {
    selectedCondition.value = condition;
  }

  void setPrice(double newPrice) {
    price.value = newPrice;
  }

  void setTitle(String newTitle) {
    title.value = newTitle;
  }

  void setDescription(String newDescription) {
    description.value = newDescription;
  }

  void addImage(String imagePath) {
    images.add(imagePath);
  }

  void removeImage(int index) {
    if (index < images.length) {
      images.removeAt(index);
    }
  }

  bool get canSubmit {
    return selectedCategory.value.isNotEmpty &&
           selectedCondition.value.isNotEmpty &&
           price.value > 0 &&
           title.value.isNotEmpty &&
           description.value.isNotEmpty &&
           images.isNotEmpty;
  }

  void submitProduct() {
    if (!canSubmit) {
      Get.snackbar(
        'Erreur',
        'Veuillez remplir tous les champs obligatoires',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    
    // Simuler la soumission
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        'Succès',
        'Votre produit a été publié avec succès !',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF00B894),
        colorText: Colors.white,
      );
      
      // Réinitialiser les champs
      resetForm();
    });
  }

  void resetForm() {
    selectedCategory.value = '';
    selectedCondition.value = '';
    price.value = 0.0;
    title.value = '';
    description.value = '';
    images.clear();
  }
}
