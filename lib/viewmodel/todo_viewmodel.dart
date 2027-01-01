
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/todo_model.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoViewModel extends Bloc<TodoEvent, TodoState> {
  TodoViewModel() : super(const TodoState()) {

    // Add Todo
    on<TodoAdded>((event, emit) {
      emit(
        TodoState(
          todos: [...state.todos, event.todo],
          filter: state.filter,
        ),
      );
    });

    // Update Todo
    on<TodoUpdated>((event, emit) {
      final updatedTodos = state.todos.map((todo) {
        if (todo.id == event.todo.id) {
          return event.todo;
        }
        return todo;
      }).toList();

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
        ),
      );
    });

    // Complete or Incomplete Todo
    on<TodoToggled>((event, emit) {
      final updatedTodos = state.todos.map((todo) {
        if (todo.id == event.id) {
          return todo.copyWith(
            isCompleted: !todo.isCompleted,
          );
        }
        return todo;
      }).toList();

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
        ),
      );
    });

    // Delete Todo
    on<TodoDeleted>((event, emit) {
      final deletedTodo = state.todos.firstWhere(
        (todo) => todo.id == event.id,
      );

      final updatedTodos = state.todos
          .where((todo) => todo.id != event.id)
          .toList();

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
        ),
      );

      _deletedTodo = deletedTodo;
    });

    // Undo Delete
    on<TodoDeletionUndone>((event, emit) {
      if (_deletedTodo != null) {
        emit(
          TodoState(
            todos: [...state.todos, _deletedTodo!],
            filter: state.filter,
          ),
        );

        _deletedTodo = null;
      }
    });

    // Filter Todo
    on<TodoFilterChanged>((event, emit) {
      emit(
        TodoState(
          todos: state.todos,
          filter: event.filter,
        ),
      );
    });
  }

  TodoModel? _deletedTodo;
}
