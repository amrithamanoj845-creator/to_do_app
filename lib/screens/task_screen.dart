import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../model/task_model.dart';
import '../services/task_service.dart';
import 'add_task_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("My Tasks"),
        centerTitle: true,
      ),

      body: ValueListenableBuilder(
        valueListenable: TaskService.taskBox.listenable(),
        builder: (context, box, child) {
          final tasks = TaskService.getPendingTasks();

          if (tasks.isEmpty) {
            return  Center(
              child: Text(
                "No Tasks Added",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),

                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (value) async {
                      task.isCompleted = value!;
                      await TaskService.updateTask(task);
                    },
                  ),

                  trailing: IconButton(
                    icon:  Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title:  Text("Delete Task"),
                            content:  Text(
                              "Do you want to delete this task?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child:  Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await task.delete();
                                  Navigator.pop(context);
                                },
                                child:  Text("Delete"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child:  Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>  AddTaskScreen(),
            ),
          );
        },
      ),
    );
  }
}
