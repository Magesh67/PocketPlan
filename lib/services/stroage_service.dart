
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pocket_plan/models/task.dart';

class TaskStorage {
  static const String boxName = 'tasks';

  static Future<void> init() async {
    await Hive.openBox<Map>(boxName);
  }

  static Box<Map> get taskBox => Hive.box<Map>(boxName);

  // SAVE TASK
  static Future<void> saveTask(Task task) async {
    await taskBox.put(task.id, task.toMap());
  }

  // GET ALL TASKS
  static List<Task> getAllTasks() {
    return taskBox.values.map((data) {
      return Task.fromMap(
        Map<String, dynamic>.from(data),
      );
    }).toList();
  }

  // DELETE TASK
  static Future<void> deleteTask(String id) async {
    await taskBox.delete(id);
  }
}
