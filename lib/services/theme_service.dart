import 'package:material_ui/material_ui.dart';

class ThemeService {
  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.system);

  static void toggle(bool isDark) {
    mode.value = isDark ? ThemeMode.light : ThemeMode.dark;
  }
}
