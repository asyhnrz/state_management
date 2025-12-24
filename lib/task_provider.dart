import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_data.dart';

class TaskProvider extends StatelessWidget {
  const TaskProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<TaskData>(
          builder: (context, taskData, child) {
            return Text('Task Provider (${taskData.taskCount})');
          },
        ),
        backgroundColor: Colors.blueGrey,
      ),
      body: Consumer<TaskData>(
        builder: (context, taskData, child) {
          return ListView.builder(
            itemCount: taskData.taskCount,
            itemBuilder: (context, index) {
              final task = taskData.tasks[index];

              return CheckboxListTile(
                title: Text(
                  task.name,
                  style: TextStyle(
                    decoration: task.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                value: task.isDone,
                onChanged: (_) {
                  taskData.toggleTask(index);
                },
                secondary: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    taskData.deleteTask(index);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => const AddTaskSheet(),
          );
        },
      ),
    );
  }
}

// ===== Bottom Sheet Input =====
class AddTaskSheet extends StatelessWidget {
  const AddTaskSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String newTask = '';

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Tambah Tugas',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24),
          ),
          TextField(
            autofocus: true,
            textAlign: TextAlign.center,
            onChanged: (value) {
              newTask = value;
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (newTask.isNotEmpty) {
                Provider.of<TaskData>(context, listen: false)
                    .addTask(newTask);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}