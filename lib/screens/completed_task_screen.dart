import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../model/task_model.dart';
import '../services/task_service.dart';

class CompletedTaskScreen extends StatelessWidget {
  const CompletedTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Completed Tasks"),
        centerTitle: true,
      ),
      body: ValueListenableBuilder(
        valueListenable: TaskService.taskBox.listenable(),
        builder: (context, box, child) {
          final completedTasks = TaskService.getCompletedTasks();

          if (completedTasks.isEmpty) {
            return  Center(
              child: Text(
                "No Completed Tasks",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: completedTasks.length,
            itemBuilder: (context, index) {
              final task = completedTasks[index];

              return Card(
                margin:  EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  leading:  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  ),
                  title: Text(
                    task.title,
                    style:  TextStyle(

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(task.description),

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
                              "Are you sure you want to delete this completed task?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child:  Text("Cancel"),
                              ),
                              ElevatedButton(
                                onPressed: () async {
                                  await task.delete();

                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                     SnackBar(
                                      content: Text(
                                        "Task deleted successfully",
                                      ),
                                    ),
                                  );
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
    );
  }
}