import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:marshrut/core/l10n/en.dart';
import 'package:marshrut/core/l10n/l10n.dart';
import 'package:marshrut/core/utils/formatters.dart';

/// Все ключи L.tr('…') из исходников lib/: соседние строковые литералы
/// склеиваются, как это делает Dart.
List<String> trKeysInSources() {
  final keys = <String>[];
  final call = RegExp(r'L\.tr\(\s*');
  final literal = RegExp(
    r"""^'((?:[^'\\]|\\.)*)'\s*|^"((?:[^"\\]|\\.)*)"\s*""",
  );
  final files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'));
  for (final file in files) {
    // Комментарии пропускаем: в них бывают примеры вызова L.tr.
    final src = file
        .readAsLinesSync()
        .where((line) => !line.trimLeft().startsWith('//'))
        .join('\n');
    for (final m in call.allMatches(src)) {
      var rest = src.substring(m.end);
      final buffer = StringBuffer();
      var found = false;
      while (true) {
        final lit = literal.firstMatch(rest);
        if (lit == null) break;
        found = true;
        buffer.write((lit.group(1) ?? lit.group(2))!.replaceAll(r"\'", "'"));
        rest = rest.substring(lit.end);
      }
      // L.tr(переменная) — динамический текст (например, ошибка сервера).
      if (found) keys.add(buffer.toString());
    }
  }
  return keys;
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ru');
    await initializeDateFormatting('en');
  });
  tearDown(() => L.use(L.ru));

  test('по умолчанию русский: строка возвращается как есть', () {
    expect(L.code, L.ru);
    expect(L.tr('Привет, {name}!', {'name': 'Алия'}), 'Привет, Алия!');
  });

  test('английский: перевод из словаря и подстановка значений', () {
    L.use(L.en);
    expect(L.isEnglish, isTrue);
    expect(L.tr('Привет, {name}!', {'name': 'Aliya'}), 'Hi, Aliya!');
    // Строки без перевода остаются русскими, а не пустыми.
    expect(L.tr('нет такой строки'), 'нет такой строки');
  });

  test('неизвестный код языка считается русским', () {
    L.use('de');
    expect(L.code, L.ru);
  });

  test('форматирование дат и чисел по-английски', () {
    L.use(L.en);
    final d = DateTime(2026, 3, 5);
    expect(Fmt.day(d), 'March 5');
    expect(Fmt.dayWithWeekday(d), 'Thursday, March 5');
    expect(Fmt.minutes(90), '1 h 30 min');
    expect(Fmt.hours(2.5), '2.5');
    expect(Fmt.hoursWord(1), 'hour');
    expect(Fmt.count(1, 'день', 'дня', 'дней'), '1 day');
    expect(Fmt.count(5, 'день', 'дня', 'дней'), '5 days');
    expect(weekdayShort.first, 'Mo');
  });

  test('у каждой строки L.tr в коде есть английский перевод', () {
    final keys = trKeysInSources();
    expect(keys, isNotEmpty);
    // В ключе не должно быть интерполяции $ — иначе ключ не найдётся.
    final interpolated = keys.where((k) => k.contains(r'$')).toSet();
    expect(interpolated, isEmpty, reason: 'используйте {имя} вместо \$');
    final missing = keys.where((k) => !enStrings.containsKey(k)).toSet();
    expect(missing, isEmpty, reason: 'нет перевода в lib/core/l10n/en_*.dart');
  });

  test('в переводе те же {подстановки}, что и в русской строке', () {
    final slot = RegExp(r'\{(\w+)\}');
    Set<String> slots(String s) =>
        slot.allMatches(s).map((m) => m.group(1)!).toSet();
    for (final e in enStrings.entries) {
      expect(slots(e.value), slots(e.key), reason: e.key);
    }
  });
}
