import 'package:flutter_architechtures/models/task.dart';

abstract class TaskView {
  void showTasks(List<Task> tasks);

  void showError(String message);
}
