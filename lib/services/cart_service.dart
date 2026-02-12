import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  static const String _cartKey = 'cart';

  Future<List<CartItem>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getStringList(_cartKey) ?? [];
    return cartJson.map((item) {
      final map = jsonDecode(item) as Map<String, dynamic>;
      return CartItem(
        product: _productFromMap(map['product'] as Map<String, dynamic>),
        quantity: map['quantity'] as int,
      );
    }).toList();
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final cart = await getCart();
    final existingIndex = cart.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      cart[existingIndex] = cart[existingIndex].copyWith(
        quantity: cart[existingIndex].quantity + quantity,
      );
    } else {
      cart.add(CartItem(product: product, quantity: quantity));
    }
    
    await _saveCart(cart);
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    final cart = await getCart();
    final index = cart.indexWhere((item) => item.product.id == productId);
    
    if (index >= 0) {
      if (quantity <= 0) {
        cart.removeAt(index);
      } else {
        cart[index] = cart[index].copyWith(quantity: quantity);
      }
      await _saveCart(cart);
    }
  }

  Future<void> removeFromCart(String productId) async {
    final cart = await getCart();
    cart.removeWhere((item) => item.product.id == productId);
    await _saveCart(cart);
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }

  Future<int> getCartCount() async {
    final cart = await getCart();
    return cart.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  Future<int> getTotalAmount() async {
    final cart = await getCart();
    return cart.fold<int>(0, (sum, item) => sum + item.totalPrice);
  }

  Future<void> _saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = cart.map((item) {
      return jsonEncode({
        'product': _productToMap(item.product),
        'quantity': item.quantity,
      });
    }).toList();
    await prefs.setStringList(_cartKey, cartJson);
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
