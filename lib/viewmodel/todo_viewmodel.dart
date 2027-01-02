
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
          lastDeletedTodo: state.lastDeletedTodo,
          lastDeletedIndex: state.lastDeletedIndex,
        ),
      );
    });

    // Update Todo
    on<TodoUpdated>((event, emit) {
      final updatedTodos = state.todos.map((todo) {
        return todo.id == event.todo.id ? event.todo : todo;
      }).toList();

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
          lastDeletedTodo: state.lastDeletedTodo,
          lastDeletedIndex: state.lastDeletedIndex,
        ),
      );
    });

    // Complete or Pending Todo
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
          lastDeletedTodo: state.lastDeletedTodo,
          lastDeletedIndex: state.lastDeletedIndex,
        ),
      );
    });

    // Delete Todo
    on<TodoDeleted>((event, emit) {
      final deletedIndex = state.todos.indexWhere(
        (todo) => todo.id == event.id,
      );

      if (deletedIndex == -1) return;

      final deletedTodo = state.todos[deletedIndex];

      final updatedTodos = List<TodoModel>.from(state.todos);
      updatedTodos.removeAt(deletedIndex);

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
          lastDeletedTodo: deletedTodo,
          lastDeletedIndex: deletedIndex,
        ),
      );
    });

    // Undo Delete
    on<TodoDeletionUndone>((event, emit) {
      final deletedTodo = state.lastDeletedTodo;
      final deletedIndex = state.lastDeletedIndex;

      if (deletedTodo == null || deletedIndex == null) return;

      final updatedTodos = List<TodoModel>.from(state.todos);

      final insertIndex = deletedIndex.clamp(
        0,
        updatedTodos.length,
      );

      updatedTodos.insert(insertIndex, deletedTodo);

      emit(
        TodoState(
          todos: updatedTodos,
          filter: state.filter,
        ),
      );
    });

    // Change Filter
    on<TodoFilterChanged>((event, emit) {
      emit(
        TodoState(
          todos: state.todos,
          filter: event.filter,
          lastDeletedTodo: state.lastDeletedTodo,
          lastDeletedIndex: state.lastDeletedIndex,
        ),
      );
    });
  }
}
