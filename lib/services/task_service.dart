import 'package:flutter_architechtures/models/task.dart';

class TaskService {
  final List<Task> _tasks = [];

  List<Task> load() {
    return _tasks;
  }

  void add(String title) {
    if (title.isEmpty) {
      throw Exception("Task is empty");
    }

    _tasks.add(Task(title));
  }
}
