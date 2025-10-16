import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flyingdarkdev/common/manager/session_manager.dart';

enum ThemeType {
  light,
  dark,
  customSolidColor,
  customGradient,
  customImage,
}

class ThemeManager {
  static final ThemeManager _instance = ThemeManager._internal();

  factory ThemeManager() {
    return _instance;
  }

  ThemeManager._internal();

  static ThemeManager get instance => _instance;

  final storage = GetStorage('shortzz');
  final Rx<ThemeType> selectedTheme = ThemeType.light.obs;
  final Rx<String?> customColor = Rx<String?>(null);
  final Rx<String?> customImagePath = Rx<String?>(null);

  void initialize() {
    _loadThemeFromStorage();
  }

  void _loadThemeFromStorage() {
    String? savedTheme = storage.read(SessionKeys.appTheme);
    String? savedColor = storage.read('${SessionKeys.appTheme}_color');
    String? savedImage = storage.read('${SessionKeys.appTheme}_image');

    if (savedTheme != null) {
      selectedTheme.value = ThemeType.values.firstWhere(
        (e) => e.toString() == 'ThemeType.$savedTheme',
        orElse: () => ThemeType.light,
      );
    }

    if (savedColor != null) {
      customColor.value = savedColor;
    }

    if (savedImage != null) {
      customImagePath.value = savedImage;
    }
  }

  void setTheme(ThemeType theme, {String? colorHex, String? imagePath}) {
    selectedTheme.value = theme;

    // Save to storage
    storage.write(SessionKeys.appTheme, theme.toString().split('.').last);

    if (colorHex != null) {
      storage.write('${SessionKeys.appTheme}_color', colorHex);
      customColor.value = colorHex;
    }

    if (imagePath != null) {
      storage.write('${SessionKeys.appTheme}_image', imagePath);
      customImagePath.value = imagePath;
    }

    // Notify listeners
    Get.forceAppUpdate();
  }

  ThemeType getSelectedTheme() {
    return selectedTheme.value;
  }

  String? getCustomColor() {
    return customColor.value;
  }

  String? getCustomImagePath() {
    return customImagePath.value;
  }

  void resetTheme() {
    selectedTheme.value = ThemeType.light;
    customColor.value = null;
    customImagePath.value = null;

    storage.remove(SessionKeys.appTheme);
    storage.remove('${SessionKeys.appTheme}_color');
    storage.remove('${SessionKeys.appTheme}_image');

    Get.forceAppUpdate();
  }
}