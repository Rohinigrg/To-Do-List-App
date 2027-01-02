import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:todo_list_app/page/widgets/add_todo_dialog.dart';
import 'package:todo_list_app/page/widgets/edit_todo_dialog.dart';

import '../viewmodel/todo_event.dart';
import '../viewmodel/todo_state.dart';
import '../viewmodel/todo_viewmodel.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Todo List'), centerTitle: true),

      body: BlocBuilder<TodoViewModel, TodoState>(
        builder: (context, state) {
          return Column(
            children: [
              // Pending Count
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Pending Tasks: ${state.pendingCount}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // Filter Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  filterButton(context, 'All', state.filter),
                  filterButton(context, 'Pending', state.filter),
                  filterButton(context, 'Completed', state.filter),
                ],
              ),

              const SizedBox(height: 10),

              // Todo List
              Expanded(
                child: state.filteredTodos.isEmpty
                    ? const Center(child: Text('No todos available'))
                    : ListView.builder(
                        itemCount: state.filteredTodos.length,
                        itemBuilder: (context, index) {
                          final todo = state.filteredTodos[index];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: ListTile(
                              leading: Checkbox(
                                value: todo.isCompleted,
                                onChanged: (value) {
                                  context.read<TodoViewModel>().add(
                                    TodoToggled(todo.id),
                                  );
                                },
                              ),

                              title: Text(
                                todo.title,
                                style: TextStyle(
                                  decoration: todo.isCompleted
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),

                              subtitle: todo.description.isEmpty
                                  ? null
                                  : Text(todo.description),

                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return BlocProvider.value(
                                            value: context
                                                .read<TodoViewModel>(),
                                            child: EditTodoDialog(todo: todo),
                                          );
                                        },
                                      );
                                    },
                                  ),

                                  IconButton(
                                    icon: const Icon(Icons.delete),
                                    onPressed: () {
                                      final viewModel = context
                                          .read<TodoViewModel>();
                                      final messenger = ScaffoldMessenger.of(
                                        context,
                                      );

                                      viewModel.add(TodoDeleted(todo.id));

                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${todo.title} deleted',
                                          ),
                                          duration: const Duration(seconds: 5),
                                          action: SnackBarAction(
                                            label: 'UNDO',
                                            onPressed: () {
                                              viewModel.add(
                                                const TodoDeletionUndone(),
                                              );

                                              messenger.hideCurrentSnackBar();
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),

      // Add Todo Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (dialogContext) {
              return BlocProvider.value(
                value: context.read<TodoViewModel>(),
                child: const AddTodoDialog(),
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget filterButton(
    BuildContext context,
    String filter,
    String selectedFilter,
  ) {
    return ElevatedButton(
      onPressed: () {
        context.read<TodoViewModel>().add(TodoFilterChanged(filter));
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: selectedFilter == filter
            ? Colors.brown
            : Colors.grey.shade300,
        foregroundColor: selectedFilter == filter ? Colors.white : Colors.black,
      ),
      child: Text(filter),
    );
  }
}
