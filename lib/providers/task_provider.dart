import 'package:firebase_todo_app/models/task_model.dart';
import 'package:firebase_todo_app/services/task_service.dart';
import 'package:flutter/material.dart';


class TaskProvider extends ChangeNotifier {

  final TaskService _taskService = TaskService();

  List<Task> tasks = [];

  bool isLoading = false;

  // FETCH TASKS
  Future<void> fetchTasks() async {

    isLoading = true;
    notifyListeners();

    tasks = await _taskService.fetchTasks();

    isLoading = false;
    notifyListeners();
  }

  // ADD TASK
  Future<void> addTask(String title) async {

    Task task = Task(
      id: "",
      title: title,
      isCompleted: false,
    );

    await _taskService.addTask(task);

    await fetchTasks();
  }

  // DELETE TASK
  Future<void> deleteTask(String id) async {

    await _taskService.deleteTask(id);

    await fetchTasks();
  }

  // TOGGLE COMPLETE
  Future<void> toggleTask(Task task) async {

    task.isCompleted = !task.isCompleted;

    await _taskService.updateTask(task);

    await fetchTasks();
  }

  // UPDATE TASK TITLE
  Future<void> updateTaskTitle(Task task, String newTitle) async {

    task.title = newTitle;

    await _taskService.updateTask(task);

    await fetchTasks();
  }
}