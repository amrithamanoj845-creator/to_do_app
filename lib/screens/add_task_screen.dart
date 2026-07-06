import 'package:flutter/material.dart';
import '../model/task_model.dart';
import '../services/task_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Add Task"),
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration:  InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
             SizedBox(height: 20),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration:  InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
             SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (titleController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(
                        content: Text("Please enter a title"),
                      ),
                    );
                    return;
                  }

                  Task task = Task(
                    title: titleController.text.trim(),
                    description: descriptionController.text.trim(),
                    isCompleted: false,
                  );

                  await TaskService.addTask(task);

                  Navigator.pop(context);
                },
                child: const Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}