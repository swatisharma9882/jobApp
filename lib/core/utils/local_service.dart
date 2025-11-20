import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';

class LocaleService extends GetxService {
  static const String defaultLang = 'en';
  final _locale = Rx<Locale>(const Locale(defaultLang));

  Locale get locale => _locale.value;

  // load saved or fallback
  Locale getLocale() {
    final saved = AppStorage().getLanguage();
    return saved != null ? Locale(saved) : const Locale(defaultLang);
  }

  Future<void> changeLocale(String langCode) async {
    _locale.value = Locale(langCode);
    await AppStorage().saveLanguage(langCode);
    Get.updateLocale(_locale.value);
  }
}
