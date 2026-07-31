import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocaleService {
  AppLocaleService._();

  static final AppLocaleService instance = AppLocaleService._();

  static const _preferenceKey = 'myfin_app_language';
  static const supportedLanguageCodes = <String>['tr', 'en', 'de', 'fr', 'es'];

  final ValueNotifier<Locale?> locale = ValueNotifier<Locale?>(null);

  String get selectedCode => locale.value?.languageCode ?? 'system';

  Future<void> initialize() async {
    final preferences = await SharedPreferences.getInstance();
    final code = preferences.getString(_preferenceKey);
    locale.value = supportedLanguageCodes.contains(code) ? Locale(code!) : null;
  }

  Future<void> selectLanguage(String code) async {
    final preferences = await SharedPreferences.getInstance();
    if (code == 'system') {
      await preferences.remove(_preferenceKey);
      locale.value = null;
      return;
    }
    if (!supportedLanguageCodes.contains(code)) return;
    await preferences.setString(_preferenceKey, code);
    locale.value = Locale(code);
  }

  static Locale resolveSystemLocale(
    Iterable<Locale>? preferredLocales,
    Iterable<Locale> supportedLocales,
  ) {
    final supported = supportedLocales.toList(growable: false);
    for (final preferred in preferredLocales ?? const <Locale>[]) {
      for (final candidate in supported) {
        if (candidate.languageCode == preferred.languageCode) {
          return candidate;
        }
      }
    }

    return supported.firstWhere(
      (candidate) => candidate.languageCode == 'en',
      orElse: () => const Locale('en'),
    );
  }
}
