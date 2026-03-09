import 'package:flutter/material.dart';
import 'package:flutter_architechtures/models/task.dart';
import 'package:flutter_architechtures/services/task_service.dart';
import 'package:flutter_architechtures/mvp/presentation/task_presenter.dart';
import 'package:flutter_architechtures/mvp/views/task_view.dart';
import 'package:flutter_architechtures/core/error_handler.dart';

class TaskPageMVP extends StatefulWidget {
  const TaskPageMVP({super.key});

  @override
  State<TaskPageMVP> createState() => _TaskPageMVPState();
}

class _TaskPageMVPState extends State<TaskPageMVP> implements TaskView {
  late TaskPresenter presenter;
  final textController = TextEditingController();
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    presenter = TaskPresenter(TaskService(), this);

    try {
      presenter.load();
    } catch (e) {
      showError(ErrorHandler.handle(e));
    }
  }

  @override
  void showTasks(List<Task> tasks) {
    setState(() {
      this.tasks = tasks;
    });
  }

  @override
  void showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MVP Tasks")),
      body: Column(
        children: [
          TextField(controller: textController),
          ElevatedButton(
            onPressed: () {
              try {
                presenter.add(textController.text);
                textController.clear();
              } catch (e) {
                showError(ErrorHandler.handle(e));
              }
            },
            child: const Text("Add"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (_, i) => ListTile(title: Text(tasks[i].title)),
            ),
          ),
        ],
      ),
    );
  }
}
