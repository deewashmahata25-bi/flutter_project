import 'dart:io';

import 'package:flutter/material.dart';
import 'package:my_app/model/create_product_model.dart';
import 'package:my_app/model/new_product_model.dart';
import 'package:my_app/services/product_service.dart';

class NewProductProvider extends ChangeNotifier {
  NewProductProvider({ProductService? apiService})
    : _apiService = apiService ?? ProductService();

  final ProductService _apiService;

  final List<NewProductModel> _products = [];
  final List<NewProductModel> _wishlist = [];
  final List<NewProductModel> _cart = [];
  final List<CategoryModel> _categories = [];

  List<NewProductModel> get products => List.unmodifiable(_products);
  List<NewProductModel> get wishlistItems => List.unmodifiable(_wishlist);
  List<NewProductModel> get cartItems => List.unmodifiable(_cart);
  List<CategoryModel> get categories => List.unmodifiable(_categories);

  double get cartTotal => _cart.fold(0, (sum, item) => sum + item.price);

  /*
  What does this code do?
  double get cartTotal =>
      _cart.fold(0, (sum, item) => sum + item.price);

  This is a getter that calculates and returns the total price of all items in the cart.

  Instead of storing the total separately, it calculates it every time cartTotal is accessed.

  Understanding fold()

  The fold() method is used to combine all elements of a list into a single value.

  Syntax:

  list.fold(initialValue, (previousValue, currentItem) {
    return updatedValue;
  });

  In this example:

  _cart.fold(0, (sum, item) => sum + item.price);
  0 → The starting value (initial total).
  sum → The running total after each iteration.
  item → The current cart item.
  sum + item.price → Adds the current item's price to the running total.

   */

  bool isLoading = false;
  bool isCategoriesLoading = false;

  Future<void> getProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      final remoteProducts = await _apiService.fetchProducts();
      _products
        ..clear()
        ..addAll(remoteProducts);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCategories() async {
    isCategoriesLoading = true;
    notifyListeners();

    try {
      final remoteCategories = await _apiService.fetchCategories();
      _categories
        ..clear()
        ..addAll(remoteCategories);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isCategoriesLoading = false;
      notifyListeners();
    }
  }

  Future<CreateProductModel?> createProduct(CreateProductModel product) async {
    isLoading = true;
    notifyListeners();

    try {
      final createdProduct = await _apiService.createProduct(product);
      _products.insert(
        0,
        NewProductModel(
          id: createdProduct.id ?? DateTime.now().millisecondsSinceEpoch,
          title: createdProduct.title,
          slug:
              createdProduct.slug ??
              createdProduct.title.toLowerCase().replaceAll(' ', '-'),
          price: createdProduct.price,
          description: createdProduct.description,
          category: CategoryModel(
            id: createdProduct.categoryId,
            name:
                createdProduct.categoryName ??
                'Category ${createdProduct.categoryId}',
            image: createdProduct.categoryImage ?? '',
            slug:
                createdProduct.categorySlug ??
                'category-${createdProduct.categoryId}',
          ),
          images: createdProduct.images,
        ),
      );
      return createdProduct;
    } catch (e) {
      debugPrint(e.toString());
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProduct(int id, {String? title, int? price}) async {
    isLoading = true;
    notifyListeners();

    try {
      final existing = _products.firstWhere((product) => product.id == id);


      final updates = <String, dynamic>{
        'title': title ?? existing.title,
        'price': price ?? existing.price,
        'description': existing.description,
        'categoryId': existing.category.id,
        'images': existing.images,
      };

      final updated = await _apiService.updateProduct(id, updates);
      final index = _products.indexWhere((product) => product.id == id);

      if (index != -1) {
        final existing = _products[index];
        _products[index] = NewProductModel(
          id: existing.id,
          title: updated.title,
          slug: updated.slug ?? existing.slug,
          price: updated.price,
          description: existing.description,
          category: existing.category,
          images: existing.images,
        );
      }
      return true;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteProduct(int id) async {
    isLoading = true;
    notifyListeners();

    try {
      final success = await _apiService.deleteProduct(id);
      if (success) {
        _products.removeWhere((product) => product.id == id);
      }
      return success;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> uploadImage(File file) async {
    try {
      return await _apiService.uploadImage(file);
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  void toggleWishlist(NewProductModel product) {
    final exists = _wishlist.any((item) => item.id == product.id);

    if (exists) {
      _wishlist.removeWhere((item) => item.id == product.id);
    } else {
      _wishlist.add(product);
    }

    notifyListeners();
  }

  bool isInWishlist(int id) {
    return _wishlist.any((product) => product.id == id);
  }

  void toggleCart(NewProductModel product) {
    final exists = _cart.any((item) => item.id == product.id);

    if (exists) {
      _cart.removeWhere((item) => item.id == product.id);
    } else {
      _cart.add(product);
    }

    notifyListeners();
  }

  bool isInCart(int id) {
    return _cart.any((product) => product.id == id);
  }
}
