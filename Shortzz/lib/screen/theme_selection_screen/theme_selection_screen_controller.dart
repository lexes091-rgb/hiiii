import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flyingdarkdev/common/controller/base_controller.dart';
import 'package:flyingdarkdev/common/manager/theme_manager.dart';

class ThemeSelectionScreenController extends BaseController {
  final selectedColor = const Color(0xFFFFFFFF).obs;
  final selectedImagePath = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    initializeCustomColor();
  }

  void initializeCustomColor() {
    String? colorHex = ThemeManager.instance.getCustomColor();
    if (colorHex != null) {
      selectedColor.value = Color(int.parse('0x$colorHex'));
    }

    String? imagePath = ThemeManager.instance.getCustomImagePath();
    if (imagePath != null) {
      selectedImagePath.value = imagePath;
    }
  }

  void selectTheme(ThemeType theme) {
    ThemeManager.instance.setTheme(theme);
    Get.back();
  }

  void showSolidColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Pick a color'),
          content: SingleChildScrollView(
            child: _buildColorGrid(),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String colorHex = selectedColor.value.toARGB32().toRadixString(16).padLeft(8, '0');
                ThemeManager.instance.setTheme(
                  ThemeType.customSolidColor,
                  colorHex: colorHex,
                );
                Get.back();
                Get.back();
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildColorGrid() {
    final colors = [
      const Color(0xFFFF6B6B),
      const Color(0xFFFFA500),
      const Color(0xFFFFD700),
      const Color(0xFF90EE90),
      const Color(0xFF87CEEB),
      const Color(0xFF6A5ACD),
      const Color(0xFFFF69B4),
      const Color(0xFF000000),
      const Color(0xFFFFFFFF),
      const Color(0xFF808080),
      const Color(0xFF00CED1),
      const Color(0xFFFF8C00),
    ];

    return Obx(
      () => GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: colors.map((color) {
          final isSelected = selectedColor.value == color;
          return GestureDetector(
            onTap: () {
              selectedColor.value = color;
            },
            child: Container(
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: Colors.black, width: 3)
                    : Border.all(color: Colors.grey, width: 1),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(Icons.check, color: Colors.white, size: 24),
                    )
                  : null,
            ),
          );
        }).toList(),
      ),
    );
  }

  void showGradientSelector(BuildContext context) {
    Get.bottomSheet(
      Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text('Select Gradient',
                  style: Theme.of(context).textTheme.headlineSmall),
            ),
            _buildGradientOption(
              'Purple to Blue',
              const LinearGradient(
                colors: [Color(0xFF9C27B0), Color(0xFF2196F3)],
              ),
            ),
            _buildGradientOption(
              'Orange to Pink',
              const LinearGradient(
                colors: [Color(0xFFFF6F00), Color(0xFFE91E63)],
              ),
            ),
            _buildGradientOption(
              'Green to Teal',
              const LinearGradient(
                colors: [Color(0xFF4CAF50), Color(0xFF009688)],
              ),
            ),
            _buildGradientOption(
              'Red to Yellow',
              const LinearGradient(
                colors: [Color(0xFFF44336), Color(0xFFFFC107)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientOption(String name, LinearGradient gradient) {
    return InkWell(
      onTap: () {
        ThemeManager.instance.setTheme(ThemeType.customGradient);
        Get.back();
        Get.back();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        height: 80,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text(
            'Apply',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void showImageSelector(BuildContext context) {
    Get.bottomSheet(
      Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text('Select Background Image',
                  style: Theme.of(context).textTheme.headlineSmall),
            ),
            _buildImageOption('assets/images/ic_background.jpg',
                'Background 1'),
            _buildImageOption('assets/images/grey_picture.jpeg',
                'Background 2'),
            _buildImageOption(
                'assets/images/ic_no_image.png', 'Background 3'),
          ],
        ),
      ),
    );
  }

  Widget _buildImageOption(String imagePath, String name) {
    return InkWell(
      onTap: () {
        selectedImagePath.value = imagePath;
        ThemeManager.instance.setTheme(ThemeType.customImage,
            imagePath: imagePath);
        Get.back();
        Get.back();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void resetTheme() {
    ThemeManager.instance.resetTheme();
    Get.back();
  }
}