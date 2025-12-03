import 'package:todo_app/data/db/todo_db.dart';
import 'package:todo_app/views/models/todo.dart';

class TodoRepository {
  final TodoDatabase _database = TodoDatabase.instance;

  Future<List<Todo>> getAllTodos() async {
    return await _database.readAll();
  }

  Future<Todo> addTodo(String title) async {
    return await _database.create(
      Todo(title: title, completed: false),
    );
  }

  Future<void> updateTodo(Todo todo) async {
    await _database.update(todo);
  }

  Future<void> deleteTodo(int id) async {
    await _database.delete(id);
  }
}