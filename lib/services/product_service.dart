import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/mock_products.dart';
import '../models/product.dart';

class ProductService {
  static const String _productsKey = 'products';

  Future<List<Product>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final productsJson = prefs.getStringList(_productsKey);
    
    if (productsJson == null || productsJson.isEmpty) {
      await _initializeProducts();
      return mockProducts;
    }
    
    return productsJson.map((item) {
      final map = jsonDecode(item) as Map<String, dynamic>;
      return _productFromMap(map);
    }).toList();
  }

  Future<void> addProduct(Product product) async {
    final products = await getProducts();
    products.add(product);
    await _saveProducts(products);
  }

  Future<void> updateProduct(Product product) async {
    final products = await getProducts();
    final index = products.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      products[index] = product;
      await _saveProducts(products);
    }
  }

  Future<void> deleteProduct(String productId) async {
    final products = await getProducts();
    products.removeWhere((p) => p.id == productId);
    await _saveProducts(products);
  }

  Future<void> _initializeProducts() async {
    await _saveProducts(mockProducts);
  }

  Future<void> _saveProducts(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();
    final productsJson = products.map((product) {
      return jsonEncode(_productToMap(product));
    }).toList();
    await prefs.setStringList(_productsKey, productsJson);
  }

  Map<String, dynamic> _productToMap(Product product) {
    return {
      'id': product.id,
      'title': product.title,
      'price': product.price,
      'shortDescription': product.shortDescription,
      'volume': product.volume,
      'details': product.details,
      'features': product.features,
      'manufacturer': product.manufacturer,
      'suitableFor': product.suitableFor,
      'effects': product.effects,
      'iconCode': product.icon.codePoint,
    };
  }

  Product _productFromMap(Map<String, dynamic> map) {
    final int iconCode = map['iconCode'] as int;
    IconData icon;
    
    // Используем предопределенные иконки
    switch (iconCode) {
      case 0xe3f4: // spa_outlined
        icon = Icons.spa_outlined;
        break;
      case 0xe1c9: // biotech_outlined
        icon = Icons.biotech_outlined;
        break;
      case 0xf0898: // water_drop_outlined
        icon = Icons.water_drop_outlined;
        break;
      case 0xe3e8: // local_florist_outlined
        icon = Icons.local_florist_outlined;
        break;
      case 0xe1d9: // eco_outlined
        icon = Icons.eco_outlined;
        break;
      case 0xe3a9: // face_outlined
        icon = Icons.face_outlined;
        break;
      case 0xe87e: // favorite_border
        icon = Icons.favorite_border;
        break;
      case 0xe83a: // star_border
        icon = Icons.star_border;
        break;
      default:
        icon = Icons.spa_outlined;
    }
    
    return Product(
      id: map['id'] as String,
      title: map['title'] as String,
      price: map['price'] as int,
      shortDescription: map['shortDescription'] as String,
      volume: map['volume'] as String,
      details: map['details'] as String,
      features: List<String>.from(map['features'] as List),
      manufacturer: map['manufacturer'] as String,
      suitableFor: map['suitableFor'] as String,
      effects: List<String>.from(map['effects'] as List),
      icon: icon,
    );
  }
}
