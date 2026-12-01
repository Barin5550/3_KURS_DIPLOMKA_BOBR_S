// Английский словарь: вход, регистрация, профиль, адрес сервера, проверка
// полей форм и сообщения сервера об ошибках.
// Ключ — русская строка из кода (как в L.tr), значение — перевод.
// Сообщения сервера приходят по-русски и переводятся в ApiClient через
// L.tr(текст ошибки), поэтому они тоже записаны здесь.

/// Переводы раздела «auth».
const Map<String, String> enAuth = {
  // Общие кнопки (используют и другие разделы).
  'Сохранить': 'Save',
  'Назад': 'Back',
  // Вход и регистрация.
  'С возвращением!': 'Welcome back!',
  'Войдите, чтобы продолжить обучение': 'Sign in to continue learning',
  'Пароль': 'Password',
  'Показать пароль': 'Show password',
  'Скрыть пароль': 'Hide password',
  'Запомнить меня': 'Remember me',
  'Войти': 'Sign in',
  'Нет аккаунта? Зарегистрироваться': 'No account? Sign up',
  'Аккаунт создан. Войдите, чтобы продолжить':
      'Account created. Sign in to continue',
  'Не удалось войти: {error}': 'Could not sign in: {error}',
  'Регистрация': 'Sign up',
  'Создайте аккаунт, чтобы получить персональный план':
      'Create an account to get a personal plan',
  'Имя': 'Name',
  'Не менее 8 символов, буквы и цифры':
      'At least 8 characters, letters and digits',
  'Повторите пароль': 'Repeat password',
  'Создать аккаунт': 'Create account',
  'Уже есть аккаунт? Войти': 'Already have an account? Sign in',
  'Ошибка регистрации: {error}': 'Sign-up error: {error}',
  // Заставка.
  'Персональный план обучения': 'Your personal study plan',
  // Профиль.
  'С нами с {date}': 'With us since {date}',
  'Редактировать профиль': 'Edit profile',
  'Сменить пароль': 'Change password',
  'Мои заметки': 'My notes',
  'Мои планы': 'My plans',
  'Сервер API': 'API server',
  'Тема оформления': 'Theme',
  'Светлая': 'Light',
  'Авто': 'Auto',
  'Как в системе': 'Same as system',
  'Тёмная': 'Dark',
  'Ежедневное напоминание': 'Daily reminder',
  'Доступно в версии для Android и iOS': 'Available on Android and iOS',
  'Каждый день в {time}': 'Every day at {time}',
  'Выключено': 'Off',
  'Время напоминания': 'Reminder time',
  'Разрешите уведомления в настройках устройства':
      'Allow notifications in the device settings',
  'Напоминание установлено на {time}': 'Reminder set for {time}',
  'Выйти': 'Sign out',
  'Выйти из аккаунта?': 'Sign out?',
  'Чтобы снова открыть план, нужно будет войти.':
      'You will need to sign in again to open your plan.',
  'Удалить аккаунт': 'Delete account',
  'Аккаунт и данные удалены': 'Account and data deleted',
  'Маршрут 1.0 · курсовой проект ПМ07': 'Marshrut 1.0 · course project PM07',
  'Профиль сохранён': 'Profile saved',
  'Пароль изменён': 'Password changed',
  'Текущий пароль': 'Current password',
  'Новый пароль': 'New password',
  'Повторите новый пароль': 'Repeat new password',
  'Удалить аккаунт?': 'Delete account?',
  'Будут удалены все планы, занятия, заметки, свои темы и статистика. '
          'Отменить удаление нельзя.':
      'All plans, sessions, notes, custom topics and statistics will be '
      'deleted. This cannot be undone.',
  // Адрес сервера.
  'Сервер: {address}': 'Server: {address}',
  'Связь с сервером есть, адрес сохранён': 'Server is reachable, address saved',
  'Адрес компьютера, на котором запущен сервер «Маршрут». Его показывает '
          'окно сервера, например http://192.168.1.5:8080.':
      'Address of the computer running the Marshrut server. The server '
      'window shows it, for example http://192.168.1.5:8080.',
  'Адрес сервера': 'Server address',
  'Проверить и сохранить': 'Check and save',
  // Проверка полей форм (Validators; часть из них присылает и сервер).
  'Введите имя': 'Enter your name',
  'Имя должно содержать не менее 2 символов':
      'Name must be at least 2 characters',
  'Имя должно содержать не более 40 символов':
      'Name must be at most 40 characters',
  'Имя может содержать только буквы, пробел и дефис':
      'Name may contain only letters, spaces and hyphens',
  'Введите email': 'Enter your email',
  'Введите корректный email, например name@mail.ru':
      'Enter a valid email, for example name@mail.com',
  'Введите пароль': 'Enter your password',
  'Пароль должен содержать не менее 8 символов':
      'Password must be at least 8 characters',
  'Пароль должен содержать буквы и цифры':
      'Password must contain letters and digits',
  'Пароли не совпадают': 'Passwords do not match',
  'Заполните {field}': 'Fill in the {field}',
  'поле': 'field',
  'категорию': 'category',
  'текст заметки': 'note text',
  'Заполните поле': 'Fill in the field',
  'Заполните категорию': 'Fill in the category',
  'Заполните текст заметки': 'Fill in the note text',
  'Введите название': 'Enter a title',
  'Название должно быть не длиннее 80 символов':
      'Title must be at most 80 characters',
  'Укажите количество часов': 'Enter the number of hours',
  'Введите число, например 2 или 1,5': 'Enter a number, for example 2 or 1.5',
  'От 0,5 до 100 часов': 'From 0.5 to 100 hours',
  // Связь с сервером (ApiClient).
  'Неверный адрес сервера: {address}': 'Invalid server address: {address}',
  'Неверный адрес сервера: «{address}». Пример: http://192.168.1.5:8080':
      'Invalid server address: "{address}". Example: http://192.168.1.5:8080',
  'Сервер {address} не отвечает. Проверьте, что сервер запущен.':
      'Server {address} is not responding. Check that the server is running.',
  'Нет связи с сервером {address}. Проверьте, что сервер запущен и телефон '
          'в той же сети Wi-Fi.':
      'Cannot reach the server {address}. Check that the server is running '
      'and the phone is on the same Wi-Fi network.',
  'Сервер вернул ответ не в формате JSON (код {code})':
      'The server returned a non-JSON response (code {code})',
  'Ошибка сервера (код {code})': 'Server error (code {code})',
  'По этому адресу отвечает не сервер «Маршрута»':
      'This address is not a Marshrut server',
  // Сообщения сервера об ошибках (переводятся по тексту ответа).
  'Адрес не найден': 'Not found',
  'Некорректные данные в запросе': 'Invalid request data',
  'Внутренняя ошибка сервера': 'Internal server error',
  'Тело запроса должно быть объектом JSON':
      'The request body must be a JSON object',
  'Требуется вход в аккаунт': 'Please sign in',
  'Сессия истекла, войдите снова': 'Session expired, please sign in again',
  'План не найден': 'Plan not found',
  'Занятие не найдено': 'Session not found',
  'Тема не найдена': 'Topic not found',
  'Заметка не найдена': 'Note not found',
  'Пользователь не найден': 'User not found',
  'Неверное время напоминания': 'Invalid reminder time',
  'Выберите дни занятий и часы в неделю':
      'Choose study days and hours per week',
  'Неверная длительность': 'Invalid duration',
  'Неверный email или пароль': 'Wrong email or password',
  'Пользователь с таким email уже существует':
      'A user with this email already exists',
  'Этот email уже занят другим пользователем':
      'This email is already used by another user',
  'Текущий пароль указан неверно': 'The current password is wrong',
  'Новый пароль должен отличаться от текущего':
      'The new password must differ from the current one',
  'Пароль указан неверно': 'Wrong password',
  'Тему каталога нельзя изменить': 'A catalog topic cannot be edited',
  'Тему каталога нельзя удалить': 'A catalog topic cannot be deleted',
};
