import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/enums/task_status.dart';
import 'package:flutter_orgaflow/models/task.dart';

void main() {
  group('Task.fromMap', () {
    test('mem-parsing dokumen Firestore valid dengan benar', () {
      final now = DateTime(2026, 12, 1, 10, 0);
      final due = DateTime(2026, 12, 10, 23, 59);

      final task = Task.fromMap({
        'title': '  Buat Poster Acara  ',
        'description': 'Desain ukuran A3',
        'divisi_id': 'medkom',
        'divisi_nama': 'Medkom',
        'status': 'todo',
        'created_by': 'uid_sekre',
        'created_at': Timestamp.fromDate(now),
        'due_at': Timestamp.fromDate(due),
      }, 'task_001');

      expect(task.id, 'task_001');
      expect(task.title, 'Buat Poster Acara');
      expect(task.description, 'Desain ukuran A3');
      expect(task.divisiId, 'medkom');
      expect(task.status, TaskStatus.todo);
      expect(task.isDone, isFalse);
      expect(task.createdAt, now);
      expect(task.dueAt, due);
    });

    test('melempar InvalidTaskException jika title kosong', () {
      expect(
        () => Task.fromMap({'title': '   ', 'status': 'todo'}, 'task_002'),
        throwsA(isA<InvalidTaskException>()),
      );
    });

    test('mendukung fallback target_role jika divisi_id null', () {
      final task = Task.fromMap({
        'title': 'Rekap Kas Bulanan',
        'target_role': 'bendahara',
        'status': 'done',
      }, 'task_003');

      expect(task.divisiId, 'bendahara');
      expect(task.isDone, isTrue);
    });
  });

  group('Task getters', () {
    test('isOverdue true jika belum selesai dan melewati dueAt', () {
      final overdueTask = Task(
        id: 't1',
        title: 'Tugas Telat',
        description: '',
        divisiId: 'ristek',
        status: TaskStatus.todo,
        createdBy: 'u1',
        dueAt: DateTime.now().subtract(const Duration(days: 1)),
      );

      expect(overdueTask.isOverdue, isTrue);
    });

    test('isOverdue false jika status sudah done meskipun lewat dueAt', () {
      final doneTask = Task(
        id: 't2',
        title: 'Tugas Selesai',
        description: '',
        divisiId: 'ristek',
        status: TaskStatus.done,
        createdBy: 'u1',
        dueAt: DateTime.now().subtract(const Duration(days: 1)),
      );

      expect(doneTask.isOverdue, isFalse);
    });
  });
}
