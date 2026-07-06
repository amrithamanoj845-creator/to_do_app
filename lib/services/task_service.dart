import 'package:hive/hive.dart';
import '../model/task_model.dart';

class TaskService {
  static const String boxName = "tasks";


  static Box<Task> get taskBox => Hive.box<Task>(boxName);


  static Future<void> addTask(Task task) async {
    await taskBox.add(task);
  }

  static List<Task> getAllTasks() {
    return taskBox.values.toList();
  }

  static List<Task> getPendingTasks() {
    return taskBox.values.where((task) => !task.isCompleted).toList();
  }


  static List<Task> getCompletedTasks() {
    return taskBox.values.where((task) => task.isCompleted).toList();
  }


  static Future<void> updateTask(Task task) async {
    await task.save();
  }


  static Future<void> completeTask(Task task) async {
    task.isCompleted = true;
    await task.save();
  }

  // Delete Task
  static Future<void> deleteTask(int index) async {
    await taskBox.deleteAt(index);
  }
}
