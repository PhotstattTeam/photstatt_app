import '../models/todo.dart';

class TodoService {
  static final List<Todo> todos = [];

  static void add(String title) {
    todos.add(Todo(title: title));
  }

  static void remove(Todo t) {
    todos.remove(t);
  }

  static void toggle(Todo t) {
    t.done = !t.done;
  }

  static void edit(Todo t, String newTitle) {
    t.title = newTitle;
  }
}
