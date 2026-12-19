import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:student_life_assistant/main.dart';
import 'package:student_life_assistant/models/external_todo.dart';
import 'package:student_life_assistant/screens/external_tasks_screen.dart';
import 'package:student_life_assistant/services/external_todo_service.dart';

class _CompleterService extends ExternalTodoService {
  _CompleterService(this.result);

  final Future<List<ExternalTodo>> result;

  @override
  Future<List<ExternalTodo>> fetchTodos() => result;
}

class _FlakyService extends ExternalTodoService {
  bool _hasFailed = false;

  @override
  Future<List<ExternalTodo>> fetchTodos() {
    if (!_hasFailed) {
      _hasFailed = true;
      return Future<List<ExternalTodo>>.error(Exception('offline'));
    }
    return Future<List<ExternalTodo>>.value(const [
      ExternalTodo(
        userId: 1,
        id: 1,
        title: 'delectus aut autem',
        completed: false,
      ),
    ]);
  }
}

class _EmptyService extends ExternalTodoService {
  @override
  Future<List<ExternalTodo>> fetchTodos() async => const [];
}

Widget _wrap(Widget child) => MaterialApp(home: child);

void main() {
  test('ExternalTodo.fromJson memetakan tipe data dengan benar', () {
    final todo = ExternalTodo.fromJson(const {
      'userId': 1,
      'id': 7,
      'title': 'Belajar REST API',
      'completed': true,
    });

    expect(todo.userId, 1);
    expect(todo.id, 7);
    expect(todo.title, 'Belajar REST API');
    expect(todo.completed, isTrue);
  });

  test(
    'ExternalTodoService meminta endpoint todos dan mem-parsing JSON',
    () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode([
            {
              'userId': 1,
              'id': 1,
              'title': 'delectus aut autem',
              'completed': false,
            },
            {
              'userId': 1,
              'id': 2,
              'title': 'quis ut nam facilis',
              'completed': true,
            },
          ]),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final todos = await ExternalTodoService(client: client).fetchTodos();

      expect(captured.method, 'GET');
      expect(
        captured.url.toString(),
        'https://jsonplaceholder.typicode.com/todos?_limit=10',
      );
      expect(captured.headers['Accept'], 'application/json');
      expect(todos, hasLength(2));
      expect(todos.first.title, 'delectus aut autem');
      expect(todos.last.completed, isTrue);
    },
  );

  test('ExternalTodoService melempar error saat status bukan 200', () async {
    final client = MockClient((_) async => http.Response('server error', 500));

    await expectLater(
      ExternalTodoService(client: client).fetchTodos(),
      throwsA(
        isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Gagal mengambil data. Status: 500'),
        ),
      ),
    );
  });

  test(
    'ExternalTodoService melempar FormatException saat JSON bukan list',
    () async {
      final client = MockClient(
        (_) async => http.Response('{"message":"oops"}', 200),
      );

      await expectLater(
        ExternalTodoService(client: client).fetchTodos(),
        throwsA(isA<FormatException>()),
      );
    },
  );

  testWidgets('Home menampilkan kartu External Task Feed', (tester) async {
    await tester.pumpWidget(const Step4App());
    await tester.dragUntilVisible(
      find.text('External Task Feed'),
      find.byType(SingleChildScrollView),
      const Offset(0, -250),
    );
    expect(find.text('External Task Feed'), findsOneWidget);
  });

  testWidgets('Loading state tampil lalu success state menampilkan data', (
    tester,
  ) async {
    final completer = Completer<List<ExternalTodo>>();
    await tester.pumpWidget(
      _wrap(ExternalTasksScreen(service: _CompleterService(completer.future))),
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(const [
      ExternalTodo(
        userId: 1,
        id: 1,
        title: 'delectus aut autem',
        completed: false,
      ),
      ExternalTodo(
        userId: 1,
        id: 2,
        title: 'quis ut nam facilis',
        completed: true,
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('delectus aut autem'), findsOneWidget);
    expect(find.text('External ID: 1'), findsOneWidget);
    expect(find.text('quis ut nam facilis'), findsOneWidget);
    expect(find.text('External ID: 2'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(2));
  });

  testWidgets('Error state menampilkan pesan dan tombol Coba lagi', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(ExternalTasksScreen(service: _FlakyService())),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Data belum dapat dimuat. Silakan coba lagi.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Coba lagi'));
    await tester.pumpAndSettle();

    expect(find.text('delectus aut autem'), findsOneWidget);
    expect(
      find.text('Data belum dapat dimuat. Silakan coba lagi.'),
      findsNothing,
    );
  });

  testWidgets('Empty state tampil saat API mengembalikan list kosong', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(ExternalTasksScreen(service: _EmptyService())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Belum ada data eksternal.'), findsOneWidget);
  });

  testWidgets('Pull to refresh memuat ulang data', (tester) async {
    final service = _FlakyService();
    await tester.pumpWidget(_wrap(ExternalTasksScreen(service: service)));
    await tester.pumpAndSettle();

    // Kondisi awal gagal, lalu retry berhasil dan list tampil.
    await tester.tap(find.text('Coba lagi'));
    await tester.pumpAndSettle();
    expect(find.text('delectus aut autem'), findsOneWidget);

    await tester.fling(find.byType(ListView), const Offset(0, 300), 1000);
    await tester.pumpAndSettle();
    expect(find.text('delectus aut autem'), findsOneWidget);
  });
}
