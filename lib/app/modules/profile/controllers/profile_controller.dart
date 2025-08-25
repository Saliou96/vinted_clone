import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString userName = 'Utilisateur Vinted'.obs;
  final RxString userEmail = 'utilisateur@example.com'.obs;
  final RxString userAvatar = 'https://via.placeholder.com/100x100/09B1BA/FFFFFF?text=U'.obs;
  final RxInt totalProducts = 12.obs;
  final RxInt totalSales = 8.obs;
  final RxInt totalLikes = 45.obs;
  final RxList<Map<String, dynamic>> userProducts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProducts();
  }

  void loadUserProducts() {
    isLoading.value = true;
    
    // Simuler le chargement des produits de l'utilisateur
    Future.delayed(const Duration(seconds: 1), () {
             userProducts.value = [
         {
           'id': '1',
           'title': 'Nike Air Max 270',
           'price': 45.0,
           'image': 'assets/images/nike_shoes.jpg',
           'status': 'En vente',
           'views': 24,
           'likes': 12,
         },
         {
           'id': '2',
           'title': 'Levi\'s 501 Vintage',
           'price': 25.0,
           'image': 'assets/images/levis_jeans.jpg',
           'status': 'Vendu',
           'views': 18,
           'likes': 8,
         },
         {
           'id': '3',
           'title': 'Zara Blazer',
           'price': 35.0,
           'image': 'assets/images/zara_blazer.jpg',
           'status': 'En vente',
           'views': 15,
           'likes': 5,
         },
       ];
      isLoading.value = false;
    });
  }

  void editProfile() {
    // Navigation vers l'édition du profil
    Get.snackbar(
      'Profil',
      'Fonctionnalité d\'édition du profil à implémenter',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void viewSettings() {
    // Navigation vers les paramètres
    Get.snackbar(
      'Paramètres',
      'Fonctionnalité des paramètres à implémenter',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void viewFavorites() {
    // Navigation vers les favoris
    Get.snackbar(
      'Favoris',
      'Fonctionnalité des favoris à implémenter',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void viewOrders() {
    // Navigation vers les commandes
    Get.snackbar(
      'Commandes',
      'Fonctionnalité des commandes à implémenter',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar(
                'Déconnexion',
                'Vous avez été déconnecté avec succès',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );
  }
}
