import 'package:flutter_architechtures/services/task_service.dart';
import 'package:flutter_architechtures/models/task.dart';

class TaskController {
  final TaskService service;

  TaskController(this.service);

  List<Task> load() {
    return service.load();
  }

  void add(String title) {
    service.add(title);
  }
}
