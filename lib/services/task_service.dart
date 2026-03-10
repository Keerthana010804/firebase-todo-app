import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/task_model.dart';

class TaskService {
  // In production, consider using environment variables for security
  final String baseUrl =
      "https://fir-todo-app-f2e22-default-rtdb.asia-southeast1.firebasedatabase.app/tasks";

  // FETCH TASKS
  Future<List<Task>> fetchTasks() async {

    final response = await http.get(Uri.parse("$baseUrl.json"));

    if (response.body == "null") {
      return [];
    }

    final data = json.decode(response.body) as Map<String, dynamic>;

    List<Task> tasks = [];

    data.forEach((key, value) {
      tasks.add(Task.fromJson(key, value));
    });

    return tasks;
  }

  // ADD TASK
  Future<void> addTask(Task task) async {

    await http.post(
      Uri.parse("$baseUrl.json"),
      body: json.encode(task.toJson()),
    );
  }

  // DELETE TASK
  Future<void> deleteTask(String id) async {

    await http.delete(
      Uri.parse("$baseUrl/$id.json"),
    );
  }

  // UPDATE TASK
  Future<void> updateTask(Task task) async {

    await http.patch(
      Uri.parse("$baseUrl/${task.id}.json"),
      body: json.encode(task.toJson()),
    );
  }
}