
import 'package:equatable/equatable.dart';
import '../model/todo_model.dart';

class TodoState extends Equatable {
  final List<TodoModel> todos;
  final String filter;

  const TodoState({
    this.todos = const [],
    this.filter = 'All',
  });

  // Get filtered todos
  List<TodoModel> get filteredTodos {
    if (filter == 'Pending') {
      return todos.where((todo) => !todo.isCompleted).toList();
    } else if (filter == 'Completed') {
      return todos.where((todo) => todo.isCompleted).toList();
    }

    return todos;
  }

  // Count pending todos
  int get pendingCount {
    return todos.where((todo) => !todo.isCompleted).length;
  }

  @override
  List<Object?> get props => [todos, filter];
}
