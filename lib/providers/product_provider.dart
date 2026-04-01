import 'package:flutter/material.dart';
import '../services/api_client.dart';

class ProductProvider extends ChangeNotifier {
  final ApiClient _apiClient = ApiClient();

  List _products = [];
  bool _isLoading = false;
  List<String> _categories = ['All Products'];
  String _selectedCategory = 'All Products';

  List get products => _products;
  bool get isLoading => _isLoading;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;

  // Fetch products from API with optional category filtering
  Future<void> fetchProducts({String? category}) async {
    _isLoading = true;
    notifyListeners();

    final response = await _apiClient.getProducts(category: category);

    if (response != null && response.statusCode == 200) {
      _products = response.data['products'];
    }

    _isLoading = false;
    notifyListeners();
  }

  // Fetch all categories and extract slugs for API compatibility
  Future<void> fetchCategories() async {
    final response = await _apiClient.getCategories();

    if (response != null && response.statusCode == 200) {
      List<dynamic> data = response.data;

      // Extract 'slug' from category objects to use in API filtering paths
      _categories = ['All Products', ...data.map((e) => e['slug'].toString())];

      notifyListeners();
    }
  }

  // Update selected category and trigger product refresh
  void selectCategory(String category) {
    _selectedCategory = category;

    // If 'All Products' is selected, pass null to fetch all products
    fetchProducts(category: category == 'All Products' ? null : category);
    notifyListeners();
  }
}
