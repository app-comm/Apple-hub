import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';

bool watchTheme(BuildContext context) =>
    context.watch<ThemeController>().isDark;

class ThemeController extends ChangeNotifier {
  bool _isDark = false;

  ThemeController() {
    AppColors.isDarkMode = _isDark;
  }

  bool get isDark => _isDark;

  void toggle() {
    _isDark = !_isDark;
    AppColors.isDarkMode = _isDark;
    notifyListeners();
  }
}
