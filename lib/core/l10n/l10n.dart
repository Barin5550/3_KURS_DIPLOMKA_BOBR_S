// Файл l10n.dart — перевод интерфейса на английский.
// Слой: core (общий для всех экранов).
//
// Как устроено: строки интерфейса остаются в коде по-русски и
// оборачиваются в L.tr('Русский текст'). Если выбран английский, L.tr
// находит перевод в словаре en.dart по самому русскому тексту; если
// перевода нет, показывается русский. Переменные части пишутся в фигурных
// скобках: L.tr('Привет, {name}!', {'name': user.name}).
//
// Язык выбирается в профиле и хранится на устройстве (SessionStorage);
// MarshrutApp (app.dart) вызывает L.use при каждой смене языка.
import 'en.dart';

/// Текущий язык интерфейса и перевод строк.
abstract final class L {
  /// Русский — язык по умолчанию.
  static const ru = 'ru';

  /// Английский.
  static const en = 'en';

  /// Поддерживаемые языки в порядке показа в настройках.
  static const languages = [ru, en];

  static String _code = ru;

  /// Код текущего языка: 'ru' или 'en'.
  static String get code => _code;

  /// Выбран ли английский язык.
  static bool get isEnglish => _code == en;

  /// Переключает язык; неизвестный код считается русским.
  static void use(String code) => _code = languages.contains(code) ? code : ru;

  /// Перевод строки [ru] на текущий язык с подстановкой [args] вместо
  /// `{имя}`.
  static String tr(String ru, [Map<String, Object?> args = const {}]) {
    var text = isEnglish ? (enStrings[ru] ?? ru) : ru;
    args.forEach((key, value) => text = text.replaceAll('{$key}', '$value'));
    return text;
  }
}
