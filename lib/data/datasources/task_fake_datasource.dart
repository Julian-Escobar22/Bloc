import 'dart:async';
import 'package:uuid/uuid.dart';
import '../../domain/entities/task.dart';
import 'task_datasource.dart';

class TaskFakeDataSource implements TaskDataSource {
  final _uuid = const Uuid();
  final List<Task> _items = [
    Task(id: '1', title: 'Revisar DICOM', priority: 1, done: false),
    Task(id: '2', title: 'Diseñar Dashboard', priority: 2, done: true),
  ];

  Future<T> _latency<T>(T v) async { await Future.delayed(const Duration(milliseconds: 300)); return v; }

  @override Future<List<Task>> getAll() => _latency(List.unmodifiable(_items));

  @override Future<Task?> getById(String id) async =>
    _items.where((t)=>t.id==id).cast<Task?>().firstOrNull;

  @override Future<Task> save(Task task) async {
    final i = _items.indexWhere((t)=>t.id==task.id);
    if (i>=0) { _items[i]=task; return _latency(task); }
    final created = task.copyWith(id: _uuid.v4());
    _items.add(created); return _latency(created);
  }

  @override Future<void> delete(String id) async { _items.removeWhere((t)=>t.id==id); await _latency(true); }
}
