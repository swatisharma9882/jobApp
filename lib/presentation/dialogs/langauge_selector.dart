import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/local_service.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/generated/l10n.dart';

class LanguageSelector {
  static void show() async {
    final localeService = Get.find<LocaleService>();
    final storage = AppStorage();
    await storage.init();
    final selectedLang = storage.getLanguage() ?? 'en';

    Get.bottomSheet(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(80),
            greeting: S.current.yourPreferredLanguage,
            textStyle: Theme.of(Get.context!).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(16),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(SizeConfig.getWidth(20)),
                topRight: Radius.circular(SizeConfig.getWidth(20)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildLanguageTile(
                  title: "English",
                  langCode: 'en',
                  selectedLang: selectedLang,
                  onTap: () {
                    Get.back();
                    storage.saveLanguage('en');
                    localeService.changeLocale('en');
                  },
                ),
                _buildLanguageTile(
                  title: "العربية",
                  langCode: 'ar',
                  selectedLang: selectedLang,
                  onTap: () {
                    Get.back();
                    storage.saveLanguage('ar');
                    localeService.changeLocale('ar');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      isScrollControlled: true,
      backgroundColor: AppColors.primary,
    );
  }

  static Widget _buildLanguageTile({
    required String title,
    required String langCode,
    required String selectedLang,
    required VoidCallback onTap,
  }) {
    final isSelected = langCode == selectedLang;

    return ListTile(
      title: Text(title),
      enabled: !isSelected,
      onTap: isSelected ? null : onTap,
      trailing: isSelected
          ? Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        child: const Icon(
          Icons.check,
          color: Colors.white,
          size: 16,
        ),
      )
          : null,
    );
  }
}
