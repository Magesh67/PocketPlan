
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/data/seed_data.dart';
import 'package:pocket_plan/services/stroage_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];

bool isLoading = true;

  List<Task> get tasks => _tasks;

  // ADD TASK
  Future<void> addTask(Task task) async {

  // Prevent duplicate task IDs
  final alreadyExists = _tasks.any(
    (existingTask) => existingTask.id == task.id,
  );

  if (alreadyExists) {
    return;
  }

  await TaskStorage.saveTask(task);

  _tasks.add(task);
  notifyListeners();
}
  // EDIT TASK
 Future<void> updateTask(Task updatedTask) async {
  final index = _tasks.indexWhere(
    (task) => task.id == updatedTask.id,
  );

  if (index == -1) return;

  await TaskStorage.saveTask(updatedTask);

  _tasks[index] = updatedTask;
  notifyListeners();


    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();

      await TaskStorage.saveTask(updatedTask);
    }
  }

  // DELETE TASK
 Future<void> deleteTask(String id) async {
  final exists = _tasks.any((task) => task.id == id);

  if (!exists) return;

  await TaskStorage.deleteTask(id);

  _tasks.removeWhere((task) => task.id == id);
  notifyListeners();
}

  // TOGGLE TASK
  Future<void> toggleTask(String id, bool value) async {
  final index = _tasks.indexWhere(
    (task) => task.id == id,
  );

  if (index == -1) return;

  final task = _tasks[index];
  final previousValue = task.done;

  task.done = value;

  try {
    await TaskStorage.saveTask(task);
    notifyListeners();
  } catch (e) {
    task.done = previousValue;
    notifyListeners();
    rethrow;
  }
}
  Future<void> loadTasks() async {
  final savedTasks = TaskStorage.getAllTasks();

  if (savedTasks.isEmpty) {
    _tasks = List.from(initialTasks);

    for (final task in _tasks) {
      await TaskStorage.saveTask(task);
    }
  } else {
    _tasks = savedTasks;
  }

  isLoading = false;
  notifyListeners();
}
}
