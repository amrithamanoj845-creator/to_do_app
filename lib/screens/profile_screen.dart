import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../model/task_model.dart';
import '../services/task_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Profile"),
        centerTitle: true,
      ),
      body: ValueListenableBuilder(
        valueListenable: TaskService.taskBox.listenable(),
        builder: (context, box, child) {
          List<Task> tasks = TaskService.getAllTasks();

          int totalTasks = tasks.length;
          int completedTasks =
              tasks.where((task) => task.isCompleted).length;
          int todoTasks =
              tasks.where((task) => !task.isCompleted).length;

          return Padding(
            padding:  EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  child: Image.asset(
                    "assets/images/images.jpeg",


                  ),
                ),

                 SizedBox(height: 15),

                 Text(
                  "Amritha",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                 SizedBox(height: 30),

                Card(
                  child: ListTile(
                    leading:  Icon(Icons.list_alt),
                    title:  Text("Total Tasks"),
                    trailing: Text(totalTasks.toString()),
                  ),
                ),

                 SizedBox(height: 10),

                Card(
                  child: ListTile(
                    leading:  Icon(Icons.pending_actions),
                    title:  Text("To Do Tasks"),
                    trailing: Text(todoTasks.toString()),
                  ),
                ),

                 SizedBox(height: 10),

                Card(
                  child: ListTile(
                    leading:  Icon(
                      Icons.check_circle,

                    ),
                    title:  Text("Completed Tasks"),
                    trailing: Text(completedTasks.toString()),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}