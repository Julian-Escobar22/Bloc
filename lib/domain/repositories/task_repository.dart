import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getAll();
  Future<Task?> getById(String id);
  Future<Task> save(Task task);   // create/update
  Future<void> delete(String id);
}
