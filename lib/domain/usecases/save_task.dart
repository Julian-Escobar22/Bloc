import '../entities/task.dart';
import '../repositories/task_repository.dart';
class SaveTask { final TaskRepository repo; SaveTask(this.repo); Future<Task> call(Task t)=>repo.save(t); }
