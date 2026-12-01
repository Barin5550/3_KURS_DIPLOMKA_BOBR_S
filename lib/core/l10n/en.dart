// Файл en.dart — английский словарь интерфейса: русский текст → английский.
// Слой: core. Словарь собран из частей по разделам приложения, чтобы
// каждую часть было легко найти и дополнить.
import 'en_auth.dart';
import 'en_common.dart';
import 'en_learning.dart';
import 'en_plan.dart';

/// Все переводы: ключ — русская строка из кода, значение — английская.
const Map<String, String> enStrings = {
  ...enCommon,
  ...enAuth,
  ...enPlan,
  ...enLearning,
};
