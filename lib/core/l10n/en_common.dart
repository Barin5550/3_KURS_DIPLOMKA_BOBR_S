// Английский словарь: общие строки — формы слов для Fmt.count и Fmt.plural,
// виджеты, навигация, главная, ошибки связи.
// Ключ — русская строка из кода (как в L.tr), значение — перевод.

/// Переводы общих строк.
const Map<String, String> enCommon = {
  // Формы слов после чисел (Fmt.count): по-английски нужны только
  // форма для 1 (первая) и для остальных чисел (третья).
  'день': 'day',
  'дня': 'days',
  'дней': 'days',
  'занятие': 'session',
  'занятия': 'sessions',
  'занятий': 'sessions',
  'план': 'plan',
  'плана': 'plans',
  'планов': 'plans',
  'помидор': 'pomodoro',
  'помидора': 'pomodoros',
  'помидоров': 'pomodoros',
  'тема': 'topic',
  'тему': 'topic',
  'темы': 'topics',
  'тем': 'topics',
  // Общие кнопки и сообщения.
  'Отмена': 'Cancel',
  'Удалить': 'Delete',
  'Повторить': 'Retry',
  'Далее': 'Next',
  'Закрыть': 'Close',
  'Ошибка: {error}': 'Error: {error}',
  'Не удалось загрузить данные': 'Could not load data',
  // Вкладки навигации.
  'Главная': 'Home',
  'План': 'Plan',
  'Темы': 'Topics',
  'Статистика': 'Stats',
  'Профиль': 'Profile',
  'Заметки': 'Notes',
  // Главная.
  'Привет, {name}!': 'Hi, {name}!',
  'Сегодня, {day}': 'Today, {day}',
  '{done} из {total}': '{done} of {total}',
  '{done} из {total} ч': '{done} of {total} h',
  'Серия: {days}': 'Streak: {days}',
  'До дедлайна {days}': '{days} to deadline',
  'Окончание: {date}': 'Ends: {date}',
  'План перестроен': 'Plan rebuilt',
  'План перестроен, окончание {date}': 'Plan rebuilt, ends {date}',
  'План перестроен, но не укладывается в дедлайн':
      'Plan rebuilt, but it no longer fits the deadline',
  'Пропущено {count}': 'Missed: {count}',
  'Перестроить': 'Rebuild',
  'Быстрые действия': 'Quick actions',
  'Сейчас по плану': 'Up next',
  'часть {part} из {total}': 'part {part} of {total}',
  'Начать занятие': 'Start session',
  'Сегодня занятий нет': 'No sessions today',
  'Все занятия плана выполнены!': 'All sessions in the plan are done!',
  'Сегодня занятий нет — можно отдохнуть': 'No sessions today — time to rest',
  'Следующее: {topic}, {when}': 'Next: {topic}, {when}',
  'завтра': 'tomorrow',
  'Маршрут составит план учёбы за вас':
      'Marshrut builds your study plan for you',
  'Выберите, что хотите изучить, — приложение разложит темы по дням с учётом того, что вы уже знаете, и вашего свободного времени.':
      'Pick what you want to learn and the app will spread the topics over '
      'days, based on what you already know and your free time.',
  'Создать план': 'Create plan',
  'Как это работает': 'How it works',
  'Выберите направление': 'Choose a track',
  'Например, программирование или английский.':
      'For example, programming or English.',
  'Пройдите короткий тест': 'Take a short test',
  'Темы, которые вы уже знаете, в план не попадут.':
      'Topics you already know are left out of the plan.',
  'Укажите своё время': 'Set your time',
  'Дни и часы в неделю. План сам добавит повторения и перестроится, если занятие пропущено.':
      'Days and hours per week. The plan adds reviews and rebuilds itself '
      'if you miss a session.',
  'Сначала посмотреть темы': 'Browse topics first',
};
