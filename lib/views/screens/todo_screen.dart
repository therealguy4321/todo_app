// file: screens/todo_screen.dart
import 'package:flutter/material.dart';
import 'package:todo_app/data/repositories/todo_repository.dart';
import 'package:todo_app/views/models/todo.dart';
import 'package:todo_app/views/widgets/add_todo_widget.dart';
import 'package:todo_app/views/widgets/confirm_dialogue.dart';
import 'package:todo_app/views/widgets/edit_dialogue.dart';
import 'package:todo_app/views/widgets/empty_state_widget.dart';
import 'package:todo_app/views/widgets/loading_widget.dart';
import 'package:todo_app/views/widgets/todo_item_widget.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TodoRepository _repository = TodoRepository();
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<Todo> _todos = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    setState(() => _isLoading = true);
    try {
      _todos = await _repository.getAllTodos();
    } catch (e) {
      _showErrorSnackbar('Failed to load tasks');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _addTodo() async {
    if (_controller.text.isEmpty) {
      _focusNode.requestFocus();
      return;
    }

    try {
      await _repository.addTodo(_controller.text.trim());
      _controller.clear();
      await _loadTodos();
      _focusNode.unfocus();
    } catch (e) {
      _showErrorSnackbar('Failed to add task');
    }
  }

  Future<void> _toggleTodo(Todo todo) async {
    try {
      final updated = todo.copyWith(completed: !todo.completed);
      await _repository.updateTodo(updated);
      await _loadTodos();
    } catch (e) {
      _showErrorSnackbar('Failed to update task');
    }
  }

  Future<void> _editTodo(Todo todo) async {
    final newTitle = await showEditDialog(context, todo.title);

    if (newTitle != null && newTitle.trim().isNotEmpty) {
      try {
        final updated = todo.copyWith(title: newTitle.trim());
        await _repository.updateTodo(updated);
        await _loadTodos();
        _showSuccessSnackbar('Task updated successfully');
      } catch (e) {
        _showErrorSnackbar('Failed to update task');
      }
    }
  }

  Future<void> _deleteTodo(Todo todo) async {
    final shouldDelete = await showConfirmDialog(
      context,
      title: 'Delete Task',
      content: 'Are you sure you want to delete "${todo.title}"?',
    );

    if (shouldDelete == true) {
      try {
        await _repository.deleteTodo(todo.id!);
        await _loadTodos();
        _showErrorSnackbar('Task deleted');
      } catch (e) {
        _showWarningSnackbar('Failed to delete task');
      }
    }
  }

  void _showSuccessSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showWarningSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.blueGrey.shade50,
        appBar: AppBar(
          title: const Text('Todo App'),
          elevation: 0,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            // Input section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: AddTodoWidget(
                controller: _controller,
                focusNode: _focusNode,
                onAdd: _addTodo,
              ),
            ),

            // Task list section
            Expanded(
              child: _isLoading
                  ? const LoadingWidget()
                  : _todos.isEmpty
                  ? const EmptyStateWidget(
                      icon: Icons.list,
                      title: 'No tasks yet',
                      subtitle: 'Add your first task above',
                    )
                  : RefreshIndicator(
                      onRefresh: _loadTodos,
                      child: ListView.builder(
                        itemCount: _todos.length,
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        itemBuilder: (context, index) {
                          final todo = _todos[index];
                          return TodoItemWidget(
                            key: ValueKey(todo.id),
                            todo: todo,
                            onToggle: () => _toggleTodo(todo),
                            onEdit: () => _editTodo(todo),
                            onDelete: () => _deleteTodo(todo),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addTodo,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          tooltip: 'Add task or focus text field',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
