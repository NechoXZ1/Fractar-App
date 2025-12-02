import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';

class ProductProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _selectedCategory = 'Todos';

  List<Product> get products => _products;
  List<Product> get filteredProducts => _filteredProducts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _firestoreService.getProductsStream().listen((products) {
      _products = products;
      _applyFilter();
      notifyListeners();
    });
  }

  Future<bool> createProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.createProduct(product);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.updateProduct(product);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteProduct(String productId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.deleteProduct(productId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<Product?> getProduct(String productId) async {
    try {
      return await _firestoreService.getProduct(productId);
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_selectedCategory == 'Todos') {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products
          .where((p) => p.category == _selectedCategory)
          .toList();
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    try {
      return await _firestoreService.searchProducts(query);
    } catch (e) {
      _errorMessage = e.toString();
      return [];
    }
  }

  List<String> getCategories() {
    Set<String> categories = {'Todos'};
    for (var product in _products) {
      categories.add(product.category);
    }
    return categories.toList();
  }
}
