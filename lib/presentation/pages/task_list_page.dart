import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});
  @override State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  final _ctrl = TextEditingController();
  int _prio = 2;

  @override void initState(){ super.initState(); context.read<TaskBloc>().add(LoadTasks()); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tareas (Clean + BLoC + DI)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(children: [
              Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(labelText: 'Nueva tarea'),)),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _prio,
                items: const [
                  DropdownMenuItem(value: 1, child: Text('Alta')),
                  DropdownMenuItem(value: 2, child: Text('Media')),
                  DropdownMenuItem(value: 3, child: Text('Baja')),
                ],
                onChanged: (v)=>setState(()=>_prio=v??2),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: (){
                  final txt=_ctrl.text.trim(); if(txt.isEmpty) return;
                  context.read<TaskBloc>().add(AddTask(txt,_prio)); _ctrl.clear();
                },
                child: const Text('Añadir'),
              )
            ]),
          ),
          Expanded(
            child: BlocBuilder<TaskBloc, TaskState>(
              builder: (_, state) {
                if (state is TaskLoading || state is TaskInitial) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is TaskLoaded) {
                  if (state.items.isEmpty) return const Center(child: Text('Sin tareas'));
                  return ListView.builder(
                    itemCount: state.items.length,
                    itemBuilder: (_, i){
                      final t = state.items[i];
                      return ListTile(
                        leading: IconButton(
                          icon: Icon(t.done ? Icons.check_box : Icons.check_box_outline_blank),
                          onPressed: ()=>context.read<TaskBloc>().add(ToggleTaskEvent(t.id)),
                        ),
                        title: Text(t.title, style: TextStyle(decoration: t.done? TextDecoration.lineThrough:null)),
                        subtitle: Text(['','Alta','Media','Baja'][t.priority]),
                        trailing: IconButton(icon: const Icon(Icons.delete), onPressed: ()=>context.read<TaskBloc>().add(RemoveTask(t.id))),
                      );
                    },
                  );
                } else if (state is TaskError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
