import '../domain/entities/task.dart';
import '../domain/repositories/task_repository.dart';
import 'datasources/task_datasource.dart';
import 'datasources/webhook_notifier.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskDataSource ds;
  final CreateNotifier notifier;
  TaskRepositoryImpl({required this.ds, required this.notifier});

  @override Future<List<Task>> getAll() => ds.getAll();
  @override Future<Task?> getById(String id) => ds.getById(id);
  @override Future<void> delete(String id) => ds.delete(id);

  @override Future<Task> save(Task task) async {
    final isCreate = task.id.isEmpty;
    final t = await ds.save(task);
    if (isCreate) await notifier.onCreated(t);
    return t;
  }
}
