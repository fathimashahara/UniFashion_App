import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/dummy_data.dart' as dummyData show dummyProducts, categories;

class ProductViewModel extends ChangeNotifier {
  String _selectedCategory = 'New In';
  String _searchQuery = '';

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<String> get categories => dummyData.categories;

  List<Product> get allProducts => dummyData.dummyProducts;

  List<Product> get featuredProducts => dummyData.dummyProducts.take(2).toList();

  List<Product> get filteredProducts {
    return dummyData.dummyProducts.where((p) {
      final matchCategory =
          _selectedCategory == 'New In' || p.category == _selectedCategory;
      final matchSearch =
          p.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchCategory && matchSearch;
    }).toList();
  }

  List<Product> getByCategory(String category) {
    return dummyData.dummyProducts.where((p) => p.category == category).toList();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }
}
