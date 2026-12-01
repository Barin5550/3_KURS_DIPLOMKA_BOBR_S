import 'package:flutter_test/flutter_test.dart';
import 'package:marshrut/data/repositories/session_storage_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Тесты настроек, которые хранятся на устройстве.
void main() {
  test('тема по умолчанию тёмная', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = SessionStorageImpl(await SharedPreferences.getInstance());
    expect(storage.themeMode, 'dark');
  });

  test('выбранная пользователем тема сохраняется', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = SessionStorageImpl(await SharedPreferences.getInstance());
    await storage.saveThemeMode('light');
    expect(storage.themeMode, 'light');
  });

  test('язык по умолчанию русский', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = SessionStorageImpl(await SharedPreferences.getInstance());
    expect(storage.language, 'ru');
  });

  test('выбранный язык сохраняется', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = SessionStorageImpl(await SharedPreferences.getInstance());
    await storage.saveLanguage('en');
    expect(storage.language, 'en');
  });
}
