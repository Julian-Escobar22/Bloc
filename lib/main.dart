import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di.dart';
import 'domain/usecases/get_all_tasks.dart';
import 'domain/usecases/save_task.dart';
import 'domain/usecases/delete_task.dart';
import 'domain/usecases/toggle_task.dart';
import 'presentation/bloc/task_bloc.dart';
import 'presentation/pages/task_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //  tu URL de webhook.site si quieres probar la notificación:
  await initDI(webhookUrl: 'https://webhook.site/58058804-cb66-44d2-be29-4bf7199cde24');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tareas Clean Arch',
      home: BlocProvider(
        create: (_) => TaskBloc(
          getAll: sl<GetAllTasks>(),
          save: sl<SaveTask>(),
          del: sl<DeleteTask>(),
          toggle: sl<ToggleTask>(),
        ),
        child: const TaskListPage(),
      ),
    );
  }
}
