import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/product.dart';

class Catalog {
  static const List<String> categories = [
    'All',
    'iPhone',
    'Mac',
    'iPad',
    'Watch',
    'Audio',
  ];

  static const List<Finish> titaniumFinishes = [
    Finish('Desert Titanium', Color(0xFFC9B795)),
    Finish('Natural Titanium', Color(0xFF8A8A93)),
    Finish('White Titanium', Color(0xFFF2F2F4)),
    Finish('Black Titanium', Color(0xFF3A3A3E)),
  ];

  static const List<Finish> silverFinishes = [
    Finish('Space Gray', Color(0xFF5A5C62)),
    Finish('Silver', Color(0xFFE8E8EC)),
    Finish('Midnight', Color(0xFF1E2330)),
    Finish('Starlight', Color(0xFFF3EDE2)),
  ];

  static const List<Finish> airpodsFinishes = [
    Finish('White', Color(0xFFF5F5F7)),
    Finish('Black', Color(0xFF3A3A3E)),
  ];

  static final List<Product> all = [
    Product(
      id: 'iphone16pro',
      name: 'iPhone 16 Pro',
      category: 'iPhone',
      tagline: 'Hello, Apple Intelligence. Crafted in lustrous Desert and Natural Titanium.',
      image: 'iphone16pro',
      basePrice: 5450000,
      rating: 4.9,
      reviews: 342,
      finishes: titaniumFinishes,
      storages: const [
        StorageOption('256GB', 5450000),
        StorageOption('512GB', 6300000),
        StorageOption('1TB', 7400000),
      ],
      highlights: const [
        Highlight(Icons.memory, AppColors.blueSoft, 'A18 Pro',
            '6-core GPU, next-gen Neural Engine for Apple Intelligence'),
        Highlight(Icons.photo_camera, AppColors.softGrey, '48MP Fusion',
            '5x optical telephoto with 120mm focal length'),
        Highlight(Icons.smartphone, AppColors.softGrey, '6.3\u2033 OLED',
            'Super Retina XDR with ProMotion 120Hz & Always-On'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '33 Hours',
            'Video playback. Best battery life ever in an iPhone'),
      ],
    ),
    Product(
      id: 'iphone16promax',
      name: 'iPhone 16 Pro Max',
      category: 'iPhone',
      tagline: 'The biggest iPhone display ever with Apple Intelligence built in.',
      image: 'iphone16promax',
      basePrice: 6250000,
      oldPrice: 6600000,
      rating: 4.9,
      reviews: 342,
      finishes: titaniumFinishes,
      storages: const [
        StorageOption('256GB', 6250000),
        StorageOption('512GB', 7300000),
        StorageOption('1TB', 8450000),
      ],
      highlights: const [
        Highlight(Icons.memory, AppColors.blueSoft, 'A18 Pro',
            'Fastest chip ever in a smartphone with hardware ray tracing'),
        Highlight(Icons.photo_camera, AppColors.softGrey, '48MP Fusion',
            'Pro camera system with 5x telephoto on all lenses'),
        Highlight(Icons.smartphone, AppColors.softGrey, '6.9\u2033 OLED',
            'Largest iPhone display, Super Retina XDR, ProMotion 120Hz'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '33 Hours',
            'Video playback. Best battery life ever in an iPhone'),
      ],
    ),
    Product(
      id: 'iphone15promax',
      name: 'iPhone 15 Pro Max',
      category: 'iPhone',
      tagline: 'Titanium. A17 Pro chip. The most powerful iPhone ever.',
      image: 'iphone15promax',
      basePrice: 5800000,
      oldPrice: 6200000,
      rating: 4.9,
      reviews: 128,
      finishes: titaniumFinishes,
      storages: const [
        StorageOption('256GB', 5800000),
        StorageOption('512GB', 6700000),
        StorageOption('1TB', 7500000),
      ],
      highlights: const [
        Highlight(Icons.memory, AppColors.blueSoft, 'A17 Pro',
            'Pro-class GPU with 6 cores'),
        Highlight(Icons.photo_camera, AppColors.softGrey, '48MP Main Camera',
            'Advanced quad-pixel sensor & 5x Telephoto'),
        Highlight(Icons.shield_outlined, AppColors.softGrey, 'Titanium Design',
            'Aerospace-grade titanium with textured glass'),
      ],
    ),
    Product(
      id: 'macbookair',
      name: 'MacBook Air M3',
      category: 'Mac',
      tagline: 'Strikingly thin, blazingly fast, all-day battery.',
      image: 'macbookair',
      basePrice: 8900000,
      rating: 4.8,
      reviews: 96,
      finishes: silverFinishes,
      storages: const [
        StorageOption('256GB', 8900000),
        StorageOption('512GB', 10400000),
        StorageOption('1TB', 11900000),
      ],
      highlights: const [
        Highlight(Icons.memory, AppColors.blueSoft, 'M3 Chip',
            '8-core CPU, 10-core GPU, 100GB/s memory bandwidth'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '18 Hours',
            'All-day battery life, silent fanless design'),
        Highlight(Icons.laptop_mac, AppColors.softGrey, 'Liquid Retina',
            '13.6\u2033 display with 500 nits brightness'),
      ],
    ),
    Product(
      id: 'ipadpro',
      name: 'iPad Pro 11\u2033',
      category: 'iPad',
      tagline: 'Unbelievably thin. Impossibly powerful.',
      image: 'ipadpro',
      basePrice: 6200000,
      rating: 4.8,
      reviews: 74,
      finishes: silverFinishes,
      storages: const [
        StorageOption('256GB', 6200000),
        StorageOption('512GB', 7400000),
        StorageOption('1TB', 8900000),
      ],
      highlights: const [
        Highlight(Icons.memory, AppColors.blueSoft, 'M4 Chip',
            'Outrageous performance with Neural accelerators'),
        Highlight(Icons.tv, AppColors.softGrey, 'Ultra Retina XDR',
            'Tandem OLED, 1000 nits full-screen brightness'),
        Highlight(Icons.edit, AppColors.greenSoft, 'Apple Pencil Pro',
            'Squeeze, barrel roll, and haptic feedback'),
      ],
    ),
    Product(
      id: 'watchultra',
      name: 'Watch Ultra 2',
      category: 'Watch',
      tagline: 'The ultimate sports and adventure watch.',
      image: 'watchultra',
      basePrice: 3450000,
      rating: 4.9,
      reviews: 61,
      finishes: const [
        Finish('Natural Titanium', Color(0xFFB9B5AE)),
        Finish('Black Titanium', Color(0xFF3A3A3E)),
        Finish('Orange Alpine', Color(0xFFF06418)),
      ],
      storages: const [StorageOption('64GB', 3450000)],
      highlights: const [
        Highlight(Icons.watch, AppColors.blueSoft, 'Titanium Case',
            'Aerospace-grade titanium, 100m water resistant'),
        Highlight(Icons.visibility, AppColors.softGrey, '3000 Nits',
            'Brightest display Apple has ever made'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '36 Hours',
            'Extended battery life in low power mode'),
      ],
    ),
    Product(
      id: 'airpods4',
      name: 'AirPods 4 ANC',
      category: 'Audio',
      tagline: 'Active Noise Cancellation with the iconic open-ear fit.',
      image: 'airpods4',
      basePrice: 800000,
      rating: 4.7,
      reviews: 210,
      finishes: airpodsFinishes,
      storages: const [StorageOption('One Size', 800000)],
      highlights: const [
        Highlight(Icons.graphic_eq, AppColors.blueSoft, 'Active Noise Cancellation',
            'Voice isolation for calls with Adaptive Audio'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '30 Hours',
            'Total listening time with charging case'),
        Highlight(Icons.hearing, AppColors.softGrey, 'Hearing Aid Feature',
            'Clinical-grade hearing test built in'),
      ],
    ),
    Product(
      id: 'airpodspro',
      name: 'AirPods Pro 2',
      category: 'Audio',
      tagline: 'Adaptive Audio. Up to 2x more noise cancelled.',
      image: 'airpodspro',
      basePrice: 1150000,
      rating: 4.9,
      reviews: 188,
      finishes: airpodsFinishes,
      storages: const [StorageOption('One Size', 1150000)],
      highlights: const [
        Highlight(Icons.graphic_eq, AppColors.blueSoft, 'H2 Chip',
            'Adaptive Audio and Conversation Awareness'),
        Highlight(Icons.battery_charging_full, AppColors.greenSoft, '6 Hours',
            'Single charge, 30 hours total with case'),
        Highlight(Icons.usb, AppColors.softGrey, 'USB-C',
            'MagSafe and USB-C charging built in'),
      ],
    ),
  ];

  static List<Product> byCategory(String category) =>
      category == 'All' ? all : all.where((p) => p.category == category).toList();

  static Product byId(String id) => all.firstWhere((p) => p.id == id);
}
