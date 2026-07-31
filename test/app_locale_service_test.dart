import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myfin_mobile/services/app_locale_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppLocaleService.instance.locale.value = null;
  });

  test('defaults to the device language', () async {
    await AppLocaleService.instance.initialize();

    expect(AppLocaleService.instance.selectedCode, 'system');
    expect(AppLocaleService.instance.locale.value, isNull);
  });

  test('persists a supported language selection', () async {
    await AppLocaleService.instance.selectLanguage('es');
    final preferences = await SharedPreferences.getInstance();

    expect(AppLocaleService.instance.locale.value?.languageCode, 'es');
    expect(preferences.getString('myfin_app_language'), 'es');
  });

  test('system selection clears the saved override', () async {
    SharedPreferences.setMockInitialValues({'myfin_app_language': 'fr'});
    await AppLocaleService.instance.initialize();
    await AppLocaleService.instance.selectLanguage('system');
    final preferences = await SharedPreferences.getInstance();

    expect(AppLocaleService.instance.locale.value, isNull);
    expect(preferences.containsKey('myfin_app_language'), isFalse);
  });

  test('unsupported system language falls back to English', () {
    final locale = AppLocaleService.resolveSystemLocale(
      const [Locale('ar', 'SA')],
      const [Locale('tr'), Locale('en'), Locale('de'), Locale('fr')],
    );

    expect(locale.languageCode, 'en');
  });

  test('supported regional system language resolves by language code', () {
    final locale = AppLocaleService.resolveSystemLocale(
      const [Locale('es', 'MX')],
      const [Locale('tr'), Locale('en'), Locale('es')],
    );

    expect(locale.languageCode, 'es');
  });
}
