import '../entities/task.dart';
import '../repositories/task_repository.dart';
class GetAllTasks { final TaskRepository repo; GetAllTasks(this.repo); Future<List<Task>> call() => repo.getAll(); }
