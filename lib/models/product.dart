import 'package:flutter/material.dart';

class Finish {
  final String name;
  final Color swatch;
  const Finish(this.name, this.swatch);
}

class StorageOption {
  final String label;
  final int price;
  const StorageOption(this.label, this.price);
}

class Highlight {
  final IconData icon;
  final Color tint;
  final String title;
  final String subtitle;
  const Highlight(this.icon, this.tint, this.title, this.subtitle);
}

class Product {
  final String id;
  final String name;
  final String category;
  final String tagline;
  final String image;
  final int basePrice;
  final int? oldPrice;
  final double rating;
  final int reviews;
  final List<Finish> finishes;
  final List<StorageOption> storages;
  final List<Highlight> highlights;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.tagline,
    required this.image,
    required this.basePrice,
    required this.rating,
    required this.reviews,
    required this.finishes,
    required this.storages,
    required this.highlights,
    this.oldPrice,
  });

  String get asset => 'assets/images/products/$image.png';
}
