import 'package:get/get.dart';

class ProductSearchController extends GetxController {
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = false.obs;
  final RxList<Map<String, dynamic>> searchResults = <Map<String, dynamic>>[].obs;
  final RxList<String> recentSearches = <String>[].obs;
  final RxList<String> popularCategories = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPopularCategories();
    loadRecentSearches();
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  void performSearch(String query) {
    if (query.trim().isEmpty) return;
    
    isLoading.value = true;
    setSearchQuery(query);
    
    // Ajouter à l'historique de recherche
    if (!recentSearches.contains(query)) {
      recentSearches.insert(0, query);
      if (recentSearches.length > 10) {
        recentSearches.removeLast();
      }
    }

    // Simuler une recherche
    Future.delayed(const Duration(seconds: 1), () {
             searchResults.value = [
         {
           'id': '1',
           'title': 'Nike Air Max 270',
           'price': 45.0,
           'originalPrice': 120.0,
           'image': 'assets/images/nike_shoes.jpg',
           'condition': 'Bon état',
           'location': 'Paris',
           'likes': 12,
         },
         {
           'id': '2',
           'title': 'Levi\'s 501 Vintage',
           'price': 25.0,
           'originalPrice': 80.0,
           'image': 'assets/images/levis_jeans.jpg',
           'condition': 'Très bon état',
           'location': 'Lyon',
           'likes': 8,
         },
         {
           'id': '3',
           'title': 'iPhone 12 Pro',
           'price': 350.0,
           'originalPrice': 999.0,
           'image': 'assets/images/iphone.jpg',
           'condition': 'Excellent état',
           'location': 'Marseille',
           'likes': 25,
         },
         {
           'id': '4',
           'title': 'Zara Blazer',
           'price': 35.0,
           'originalPrice': 89.0,
           'image': 'assets/images/zara_blazer.jpg',
           'condition': 'Bon état',
           'location': 'Toulouse',
           'likes': 5,
         },
       ];
      isLoading.value = false;
    });
  }

  void loadPopularCategories() {
    popularCategories.value = [
      'Vêtements',
      'Chaussures',
      'Accessoires',
      'Électronique',
      'Livres',
      'Sport',
      'Beauté',
      'Maison',
    ];
  }

  void loadRecentSearches() {
    recentSearches.value = [
      'Nike Air Max',
      'Levi\'s 501',
      'iPhone',
      'Zara',
    ];
  }

  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
  }

  void removeRecentSearch(String search) {
    recentSearches.remove(search);
  }
}
