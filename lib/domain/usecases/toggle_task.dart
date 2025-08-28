import '../entities/task.dart';
import '../repositories/task_repository.dart';
class ToggleTask { final TaskRepository repo; ToggleTask(this.repo);
  Future<Task> call(Task t) => repo.save(t.copyWith(done: !t.done));
}