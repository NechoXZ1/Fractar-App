import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class FirestoreService {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final String _productsCollection = 'products';

  // CREATE - Add new product
  Future<String> createProduct(Product product) async {
    try {
      final DocumentReference docRef = await _firebaseFirestore
          .collection(_productsCollection)
          .add(product.toJson());
      return docRef.id;
    } catch (e) {
      print('Error creating product: $e');
      rethrow;
    }
  }

  // READ - Get all products
  Stream<List<Product>> getProductsStream() {
    try {
      return _firebaseFirestore
          .collection(_productsCollection)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => Product.fromJson(doc.data(), doc.id))
            .toList();
      });
    } catch (e) {
      print('Error getting products: $e');
      rethrow;
    }
  }

  // READ - Get single product
  Future<Product?> getProduct(String productId) async {
    try {
      final DocumentSnapshot doc = await _firebaseFirestore
          .collection(_productsCollection)
          .doc(productId)
          .get();

      if (doc.exists) {
        return Product.fromJson(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      print('Error getting product: $e');
      rethrow;
    }
  }

  // UPDATE - Update product
  Future<void> updateProduct(Product product) async {
    try {
      await _firebaseFirestore
          .collection(_productsCollection)
          .doc(product.id)
          .update(product.toJson());
    } catch (e) {
      print('Error updating product: $e');
      rethrow;
    }
  }

  // DELETE - Delete product
  Future<void> deleteProduct(String productId) async {
    try {
      await _firebaseFirestore
          .collection(_productsCollection)
          .doc(productId)
          .delete();
    } catch (e) {
      print('Error deleting product: $e');
      rethrow;
    }
  }

  // SEARCH - Search products by name or category
  Future<List<Product>> searchProducts(String query) async {
    try {
      final snapshot = await _firebaseFirestore
          .collection(_productsCollection)
          .get();

      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data(), doc.id))
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()) ||
              product.category.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      print('Error searching products: $e');
      rethrow;
    }
  }

  // GET products by category
  Stream<List<Product>> getProductsByCategory(String category) {
    try {
      return _firebaseFirestore
          .collection(_productsCollection)
          .where('category', isEqualTo: category)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => Product.fromJson(doc.data(), doc.id))
            .toList();
      });
    } catch (e) {
      print('Error getting products by category: $e');
      rethrow;
    }
  }
}
