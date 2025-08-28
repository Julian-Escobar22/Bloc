import '../../domain/entities/task.dart';
abstract class TaskDataSource {
  Future<List<Task>> getAll();
  Future<Task?> getById(String id);
  Future<Task> save(Task task);
  Future<void> delete(String id);
}
