import 'package:get_it/get_it.dart';
import 'data/datasources/task_datasource.dart';
import 'data/datasources/task_fake_datasource.dart';
import 'data/datasources/webhook_notifier.dart';
import 'data/task_repository_impl.dart';
import 'domain/repositories/task_repository.dart';
import 'domain/usecases/get_all_tasks.dart';
import 'domain/usecases/save_task.dart';
import 'domain/usecases/delete_task.dart';
import 'domain/usecases/toggle_task.dart';

final sl = GetIt.instance;

Future<void> initDI({String? webhookUrl}) async {
  // Datasource
  sl.registerLazySingleton<TaskDataSource>(() => TaskFakeDataSource());

  // Notifier (elige Webhook o Noop según si pasas URL)
  if (webhookUrl != null && webhookUrl.isNotEmpty) {
    sl.registerLazySingleton<CreateNotifier>(() => WebhookCreateNotifier(webhookUrl));
  } else {
    sl.registerLazySingleton<CreateNotifier>(() => NoopCreateNotifier());
  }

  // Repository
  sl.registerLazySingleton<TaskRepository>(() =>
    TaskRepositoryImpl(ds: sl<TaskDataSource>(), notifier: sl<CreateNotifier>()));

  // Use cases
  sl.registerLazySingleton(() => GetAllTasks(sl()));
  sl.registerLazySingleton(() => SaveTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => ToggleTask(sl()));
}
