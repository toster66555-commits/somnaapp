import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.shortDescription,
    required this.volume,
    required this.details,
    required this.features,
    required this.manufacturer,
    required this.suitableFor,
    required this.icon,
    this.effects = const <String>[],
  });

  final String id;
  final String title;
  final int price;
  final String shortDescription;
  final String volume;
  final String details;
  final List<String> features;
  final String manufacturer;
  final String suitableFor;
  final List<String> effects;
  final IconData icon;

  Product copyWith({
    String? id,
    String? title,
    int? price,
    String? shortDescription,
    String? volume,
    String? details,
    List<String>? features,
    String? manufacturer,
    String? suitableFor,
    List<String>? effects,
    IconData? icon,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      shortDescription: shortDescription ?? this.shortDescription,
      volume: volume ?? this.volume,
      details: details ?? this.details,
      features: features ?? this.features,
      manufacturer: manufacturer ?? this.manufacturer,
      suitableFor: suitableFor ?? this.suitableFor,
      effects: effects ?? this.effects,
      icon: icon ?? this.icon,
    );
  }
}
