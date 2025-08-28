import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/save_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/toggle_task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetAllTasks getAll; final SaveTask save; final DeleteTask del; final ToggleTask toggle;

  TaskBloc({required this.getAll, required this.save, required this.del, required this.toggle}) : super(TaskInitial()){
    on<LoadTasks>((_, emit) async {
      emit(TaskLoading());
      try { emit(TaskLoaded(await getAll())); } catch (e) { emit(TaskError(e.toString())); }
    });

    on<AddTask>((e, emit) async {
      final current = (state is TaskLoaded) ? (state as TaskLoaded).items : <Task>[];
      final created = await save(Task(id:'', title:e.title, priority:e.priority, done:false));
      emit(TaskLoaded([...current, created]));
    });

    on<ToggleTaskEvent>((e, emit) async {
      if (state is! TaskLoaded) return;
      final items = (state as TaskLoaded).items;
      final idx = items.indexWhere((t)=>t.id==e.id); if (idx<0) return;
      final updated = await toggle(items[idx]);
      final copy = [...items]; copy[idx]=updated; emit(TaskLoaded(copy));
    });

    on<RemoveTask>((e, emit) async {
      if (state is! TaskLoaded) return;
      await del(e.id);
      emit(TaskLoaded((state as TaskLoaded).items.where((t)=>t.id!=e.id).toList()));
    });
  }
}
