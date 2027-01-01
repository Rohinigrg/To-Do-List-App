import 'package:equatable/equatable.dart';
import 'package:todo_list_app/model/todo_model.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class TodoAdded extends TodoEvent {
  final TodoModel todo;

  const TodoAdded(this.todo);

  @override
  List<Object?> get props => [todo];
}

class TodoUpdated extends TodoEvent {
  final TodoModel todo;

  const TodoUpdated(this.todo);

  @override
  List<Object?> get props => [todo];
}

class TodoToggled extends TodoEvent {
  final String id;

  const TodoToggled(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoDeleted extends TodoEvent {
  final String id;

  const TodoDeleted(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoDeletionUndone extends TodoEvent {
  const TodoDeletionUndone();
}

class TodoFilterChanged extends TodoEvent {
  final String filter;

  const TodoFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}
