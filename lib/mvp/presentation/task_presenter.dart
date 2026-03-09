import 'package:flutter_architechtures/services/task_service.dart';
import 'package:flutter_architechtures/mvp/views/task_view.dart';

class TaskPresenter {
  final TaskService service;
  final TaskView view;

  TaskPresenter(this.service, this.view);

  void load() {
    try {
      final tasks = service.load();
      view.showTasks(tasks);
    } catch (e) {
      view.showError(e.toString());
    }
  }

  void add(String title) {
    try {
      service.add(title);
      load();
    } catch (e) {
      view.showError(e.toString());
    }
  }
}
