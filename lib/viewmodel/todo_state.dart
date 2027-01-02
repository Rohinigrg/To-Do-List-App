
import 'package:equatable/equatable.dart';
import '../model/todo_model.dart';

class TodoState extends Equatable {
  final List<TodoModel> todos;
  final String filter;
  final TodoModel? lastDeletedTodo;
  final int? lastDeletedIndex;

  const TodoState({
    this.todos = const [],
    this.filter = 'All',
    this.lastDeletedTodo,
    this.lastDeletedIndex,
  });

  List<TodoModel> get filteredTodos {
    if (filter == 'Pending') {
      return todos.where((todo) => !todo.isCompleted).toList();
    } else if (filter == 'Completed') {
      return todos.where((todo) => todo.isCompleted).toList();
    }

    return todos;
  }

  int get pendingCount {
    return todos.where((todo) => !todo.isCompleted).length;
  }

  @override
  List<Object?> get props => [
        todos,
        filter,
        lastDeletedTodo,
        lastDeletedIndex,
      ];
}
