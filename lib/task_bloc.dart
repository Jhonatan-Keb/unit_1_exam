import 'package:flutter_bloc/flutter_bloc.dart';

class Task {
	final String title;
	Task(this.title);
}

abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
	final String title;
	AddTaskEvent(this.title);
}

class DeleteTaskEvent extends TaskEvent {
	final int index;
	DeleteTaskEvent(this.index);
}

class TaskState {
	final List<Task> tasks;
	TaskState({required this.tasks});
}

class TaskBloc extends Bloc<TaskEvent, TaskState> {
	TaskBloc() : super(TaskState(tasks: [])) {
		on<AddTaskEvent>((event, emit) {
			final updatedTasks = List<Task>.from(state.tasks)..add(Task(event.title));
			emit(TaskState(tasks: updatedTasks));
		});
		on<DeleteTaskEvent>((event, emit) {
			final updatedTasks = List<Task>.from(state.tasks)..removeAt(event.index);
			emit(TaskState(tasks: updatedTasks));
		});
	}
}
