import 'package:flutter/material.dart';

class AppInfo {
  static const String appName = 'Apple Hub';
  static const String brandName = 'AppleHub';
  static const String ownerName = 'Twesigye Valentine';
  static const String ownerPhone = '+256794737318';
  static const String ownerInitials = 'TV';
  static const String storeTag = 'AUTHORIZED RESELLER';
  static const String addressLine = 'Plot 14, Kololo Hill Drive, Kampala, Uganda';
  static const String addressExtra = 'Apartment 4B, ring bell at gate';
}

class AppColors {
  static const Color bg = Color(0xFFF8F8FD);
  static const Color blue = Color(0xFF0066D6);
  static const Color blueBright = Color(0xFF0070E0);
  static const Color blueSoft = Color(0xFFE6F0FA);
  static const Color dark = Color(0xFF1C2A3A);
  static const Color textDark = Color(0xFF12141C);
  static const Color grey = Color(0xFF7E7E8E);
  static const Color green = Color(0xFF0F8242);
  static const Color greenSoft = Color(0xFFE2F9E9);
  static const Color cardBorder = Color(0xFFECECF2);
  static const Color softGrey = Color(0xFFF1EFF5);
  static const Color orange = Color(0xFFF5A623);
  static const Color redSoft = Color(0xFFFFEBEB);
}

String formatUGX(num value) {
  final s = value.round().toString();
  if (s.length <= 3) return 'UGX $s';
  final sb = StringBuffer();
  final first = s.length % 3;
  if (first > 0) sb.write(s.substring(0, first));
  for (int i = first; i < s.length; i += 3) {
    if (i > 0) sb.write(',');
    sb.write(s.substring(i, i + 3));
  }
  return 'UGX ${sb.toString()}';
}
