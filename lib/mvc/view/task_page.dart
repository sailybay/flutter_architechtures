import 'package:flutter/material.dart';
import 'package:flutter_architechtures/services/task_service.dart';
import 'package:flutter_architechtures/mvc/controllers/task_controller.dart';
import 'package:flutter_architechtures/models/task.dart';
import 'package:flutter_architechtures/core/error_handler.dart';

class TaskPageMVC extends StatefulWidget {
  const TaskPageMVC({super.key});

  @override
  State<TaskPageMVC> createState() => _TaskPageMVCState();
}

class _TaskPageMVCState extends State<TaskPageMVC> {
  late TaskController controller;
  final textController = TextEditingController();
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    controller = TaskController(TaskService());

    try {
      tasks = controller.load();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(ErrorHandler.handle(e))));
    }
  }

  void addTask() {
    try {
      controller.add(textController.text);

      setState(() {
        tasks = controller.load();
      });

      textController.clear();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(ErrorHandler.handle(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MVC Tasks")),
      body: Column(
        children: [
          TextField(controller: textController),
          ElevatedButton(onPressed: addTask, child: const Text("Add")),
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
