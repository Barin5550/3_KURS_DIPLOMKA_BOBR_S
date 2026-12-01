import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marshrut/core/l10n/l10n.dart';
import 'package:marshrut/data/db/app_database.dart';
import 'package:marshrut/data/services/reminder_service_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_app.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = memoryDatabase());

  Future<void> openProfile(
    WidgetTester tester,
    NoopReminderService reminders,
  ) async {
    final id = await tester.runAsync(
      () async => (await testAuthRepository(
        db,
      ).register(name: 'Ира', email: 'ira@mail.ru', password: 'secret123')).id,
    );
    await pumpTestApp(
      tester,
      db: db,
      prefs: {'current_user_id': id!},
      reminders: reminders,
    );
    await tester.pump(const Duration(milliseconds: 1600));
    await settle(tester);
    await tester.tap(find.text('Профиль').last);
    await settle(tester);
    await tester.scrollUntilVisible(
      find.byKey(const Key('reminder_switch')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    // Докручиваем так, чтобы переключатель был виден целиком, а не
    // прятался под нижней панелью вкладок.
    await tester.ensureVisible(find.byKey(const Key('reminder_switch')));
    await settle(tester);
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await settle(tester);
    await tester.runAsync(db.close);
  }

  testWidgets('напоминание включается и планируется', (tester) async {
    final reminders = NoopReminderService();
    await openProfile(tester, reminders);
    await tester.tap(find.byKey(const Key('reminder_switch')));
    await settle(tester);
    expect(find.textContaining('Каждый день в'), findsOneWidget);
    expect(reminders.log.last, startsWith('schedule'));
    await finish(tester);
  });

  testWidgets('на настольной платформе переключатель недоступен', (
    tester,
  ) async {
    final reminders = NoopReminderService(supportsDailyReminders: false);
    await openProfile(tester, reminders);
    expect(find.text('Доступно в версии для Android и iOS'), findsOneWidget);
    final tile = tester.widget<SwitchListTile>(
      find.byKey(const Key('reminder_switch')),
    );
    expect(tile.onChanged, isNull);
    await finish(tester);
  });

  testWidgets('удаление аккаунта: неверный пароль, затем удаление и выход', (
    tester,
  ) async {
    await openProfile(tester, NoopReminderService());
    final deleteButton = find.byKey(const Key('delete_account_button'));
    await tester.scrollUntilVisible(
      deleteButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(deleteButton);
    await tester.pump();
    await tester.tap(deleteButton);
    await settle(tester);
    expect(find.text('Удалить аккаунт?'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('delete_password_field')),
      'wrong123',
    );
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const Key('delete_account_confirm')));
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await settle(tester);
    expect(find.text('Пароль указан неверно'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('delete_password_field')),
      'secret123',
    );
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const Key('delete_account_confirm')));
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await settle(tester);
    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('Аккаунт и данные удалены'), findsOneWidget);
    final users = await tester.runAsync(() => db.select(db.users).get());
    expect(users, isEmpty);
    await finish(tester);
  });

  testWidgets('язык переключается на английский и сохраняется', (tester) async {
    await openProfile(tester, NoopReminderService());
    await tester.ensureVisible(find.byKey(const Key('language_switch')));
    await settle(tester);
    await tester.tap(find.text('English'));
    await settle(tester);
    // Вкладки и главная — по-английски.
    expect(find.text('Profile'), findsWidgets);
    expect(find.text('Профиль'), findsNothing);
    await tester.tap(find.text('Home').last);
    await settle(tester);
    expect(find.text('Hi, Ира!'), findsOneWidget);
    // Неизменные (const) виджеты главной тоже перевелись.
    expect(find.text('How it works'), findsOneWidget);
    expect(find.text('Как это работает'), findsNothing);
    // Выбор запомнен на устройстве.
    final prefs = await tester.runAsync(SharedPreferences.getInstance);
    expect(prefs!.getString('language'), 'en');
    // Возвращаем русский, чтобы не влиять на другие тесты.
    L.use(L.ru);
    await finish(tester);
  });
}
