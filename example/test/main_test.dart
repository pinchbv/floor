import 'package:example/database.dart';
import 'package:example/main.dart';
import 'package:example/task_dao.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FlutterDatabase database;
  late TaskDao taskDao;

  setUp(() async {
    database = await $FloorFlutterDatabase.inMemoryDatabaseBuilder().build();
    taskDao = database.taskDao;
  });

  testWidgets('Tapping save stores task in database', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(database.close);
    });

    await tester.runAsync(() async {
      await tester.pumpWidget(FloorApp(taskDao));
      final textFieldFinder = find.byType(TextField);
      final raisedButtonFinder = find.byType(OutlinedButton);

      await tester.enterText(textFieldFinder, 'Hello world!');
      await tester.tap(raisedButtonFinder);

      final tasks = await taskDao.findAllTasks();
      expect(tasks, isNotEmpty);
    });
  });

  testWidgets('Tapping save clears text input field', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(database.close);
    });

    await tester.runAsync(() async {
      await tester.pumpWidget(FloorApp(taskDao));
      final textFieldFinder = find.byType(TextField);
      final raisedButtonFinder = find.byType(OutlinedButton);

      await tester.enterText(textFieldFinder, 'Hello world!');
      await tester.tap(raisedButtonFinder);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await tester.pump();

      final text = tester.widget<TextField>(textFieldFinder).controller!.text;
      expect(text, isEmpty);
    });
  });

  testWidgets('Tapping save makes task appear in tasks list', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(database.close);
    });

    await tester.runAsync(() async {
      await tester.pumpWidget(FloorApp(taskDao));
      final textFieldFinder = find.byType(TextField);
      final raisedButtonFinder = find.byType(OutlinedButton);
      final listViewFinder = find.byType(ListView);
      final textFinder = find.byType(Text);

      await tester.enterText(textFieldFinder, 'Hello world!');
      await tester.tap(raisedButtonFinder);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await tester.pump();

      final text = tester.firstWidget<Text>(
        find.descendant(of: listViewFinder, matching: textFinder),
      );
      expect(text.data, equals('Hello world!'));
    });
  });
}
