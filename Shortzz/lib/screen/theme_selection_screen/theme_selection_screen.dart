import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flyingdarkdev/common/manager/theme_manager.dart';
import 'package:flyingdarkdev/common/widget/custom_app_bar.dart';
import 'package:flyingdarkdev/screen/theme_selection_screen/theme_selection_screen_controller.dart';
import 'package:flyingdarkdev/utilities/color_res.dart';
import 'package:flyingdarkdev/utilities/text_style_custom.dart';
import 'package:flyingdarkdev/utilities/theme_res.dart';

class ThemeSelectionScreen extends StatelessWidget {
  const ThemeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ThemeSelectionScreenController());

    return Scaffold(
      body: Column(
        children: [
          const CustomAppBar(title: 'App Theme'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildThemeOption(
                    context,
                    title: 'Light Theme',
                    description: 'Clean, bright interface',
                    themeType: ThemeType.light,
                    icon: Icons.light_mode,
                    controller: controller,
                  ),
                  _buildThemeOption(
                    context,
                    title: 'Dark Theme',
                    description: 'Easy on the eyes',
                    themeType: ThemeType.dark,
                    icon: Icons.dark_mode,
                    controller: controller,
                  ),
                  _buildSectionLabel('CUSTOM THEME'),
                  _buildCustomThemeOption(
                    context,
                    title: 'Solid Color',
                    description: 'Choose a custom background color',
                    icon: Icons.palette,
                    onTap: () => controller.showSolidColorPicker(context),
                  ),
                  _buildCustomThemeOption(
                    context,
                    title: 'Gradient Colors',
                    description: 'Gradient background',
                    icon: Icons.gradient,
                    onTap: () => controller.showGradientSelector(context),
                  ),
                  _buildCustomThemeOption(
                    context,
                    title: 'Image Background',
                    description: 'Use predefined images',
                    icon: Icons.image,
                    onTap: () => controller.showImageSelector(context),
                  ),
                  if (ThemeManager.instance.getSelectedTheme() != ThemeType.light &&
                      ThemeManager.instance.getSelectedTheme() != ThemeType.dark)
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: ElevatedButton(
                        onPressed: () => controller.resetTheme(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        child: const Text('Reset to Light Theme'),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required String description,
    required ThemeType themeType,
    required IconData icon,
    required ThemeSelectionScreenController controller,
  }) {
    return Obx(() {
      bool isSelected = ThemeManager.instance.getSelectedTheme() == themeType;
      return InkWell(
        onTap: () => controller.selectTheme(themeType),
        child: Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(15),
          decoration: ShapeDecoration(
            shape: SmoothRectangleBorder(
              borderRadius: SmoothBorderRadius(cornerRadius: 12, cornerSmoothing: 1),
              side: BorderSide(
                color: isSelected ? ColorRes.themeAccentSolid : Colors.grey.withValues(alpha: 0.3),
                width: isSelected ? 2 : 1,
              ),
            ),
            color: bgMediumGrey(context),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? ColorRes.themeAccentSolid : Colors.grey,
                ),
                child: Icon(icon, color: whitePure(context)),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyleCustom.outFitMedium500(
                        fontSize: 14,
                        color: textDarkGrey(context),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: TextStyleCustom.outFitLight300(
                        fontSize: 12,
                        color: textLightGrey(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: ColorRes.themeAccentSolid,
                  size: 24,
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildCustomThemeOption(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(15),
        decoration: ShapeDecoration(
          shape: SmoothRectangleBorder(
            borderRadius: SmoothBorderRadius(cornerRadius: 12, cornerSmoothing: 1),
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.3), width: 1),
          ),
          color: bgMediumGrey(context),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: ShapeDecoration(
                shape: SmoothRectangleBorder(
                  borderRadius: SmoothBorderRadius(cornerRadius: 10, cornerSmoothing: 1),
                ),
                color: Colors.grey.withValues(alpha: 0.2),
              ),
              child: Icon(icon, color: textDarkGrey(context)),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyleCustom.outFitMedium500(
                      fontSize: 14,
                      color: textDarkGrey(context),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: TextStyleCustom.outFitLight300(
                      fontSize: 12,
                      color: textLightGrey(context),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                color: textLightGrey(context), size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String title) {
    return Container(
      height: 39,
      width: double.infinity,
      color: ColorRes.bgMediumGrey,
      alignment: AlignmentDirectional.centerStart,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      margin: const EdgeInsets.symmetric(vertical: 1),
      child: Text(
        title.toUpperCase(),
        style: TextStyleCustom.outFitMedium500(
                fontSize: 13, color: ColorRes.textLightGrey)
            .copyWith(letterSpacing: 2),
      ),
    );
  }
}