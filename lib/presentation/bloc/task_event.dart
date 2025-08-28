abstract class TaskEvent {}
class LoadTasks extends TaskEvent {}
class AddTask extends TaskEvent { final String title; final int priority; AddTask(this.title, this.priority); }
class ToggleTaskEvent extends TaskEvent { final String id; ToggleTaskEvent(this.id); }
class RemoveTask extends TaskEvent { final String id; RemoveTask(this.id); }
