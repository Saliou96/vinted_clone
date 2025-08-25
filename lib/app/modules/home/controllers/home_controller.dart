import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt currentIndex = 0.obs;
  final RxBool isLoading = false.obs;
  final RxList<Map<String, dynamic>> featuredProducts = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> recentProducts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFeaturedProducts();
    loadRecentProducts();
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  void loadFeaturedProducts() {
    isLoading.value = true;
    // Simuler un chargement
    Future.delayed(const Duration(seconds: 1), () {
             featuredProducts.value = [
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
       ];
      isLoading.value = false;
    });
  }

  void loadRecentProducts() {
    // Simuler un chargement
    Future.delayed(const Duration(milliseconds: 500), () {
             recentProducts.value = [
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
         {
           'id': '5',
           'title': 'Adidas Stan Smith',
           'price': 30.0,
           'originalPrice': 85.0,
           'image': 'assets/images/adidas_shoes.jpg',
           'condition': 'Très bon état',
           'location': 'Nantes',
           'likes': 15,
         },
       ];
    });
  }

  void toggleLike(String productId) {
    // Logique pour liker/unliker un produit
    final featuredIndex = featuredProducts.indexWhere((product) => product['id'] == productId);
    if (featuredIndex != -1) {
      final currentLikes = featuredProducts[featuredIndex]['likes'] as int;
      featuredProducts[featuredIndex]['likes'] = currentLikes + 1;
      featuredProducts.refresh();
    }

    final recentIndex = recentProducts.indexWhere((product) => product['id'] == productId);
    if (recentIndex != -1) {
      final currentLikes = recentProducts[recentIndex]['likes'] as int;
      recentProducts[recentIndex]['likes'] = currentLikes + 1;
      recentProducts.refresh();
    }
  }
}
