import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:todo_app/models/task.dart';
import 'package:intl/intl.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  double? _deviceHeight, _deviceWidth;
  String? content;
  Box? _box;

  final Color primaryColor = Colors.teal;
  final Color secondaryColor = Colors.grey.shade200;
  final Color doneColor = Colors.green;

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        title: const Text(
          "Daily Planner",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        toolbarHeight: _deviceHeight! * 0.1,
        backgroundColor: primaryColor,
        elevation: 4,
        centerTitle: true,
      ),
      body: Padding(padding: const EdgeInsets.all(12.0), child: _tasksWidget()),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          displayTaskPop();
        },
        backgroundColor: primaryColor,
        child: const Icon(Icons.add, size: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  Widget _todoList() {
    List tasks = _box!.values.toList();

    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          "No tasks yet! Tap + to add your first todo.",
          style: TextStyle(fontSize: 16, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (BuildContext context, int index) {
        var task = Task.fromMap(tasks[index]);

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          elevation: 3,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            tileColor: task.done ? Colors.grey.shade300 : Colors.white,
            title: Text(
              task.todo,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                decoration: task.done ? TextDecoration.lineThrough : null,
                color: task.done ? Colors.black54 : Colors.black87,
              ),
            ),
            subtitle: Text(
              DateFormat('EEEE, d MMM').format(task.timeStamp),
              style: const TextStyle(fontSize: 14, color: Colors.black45),
            ),
            trailing: Icon(
              task.done
                  ? Icons.check_box_outlined
                  : Icons.check_box_outline_blank,
              color: task.done ? doneColor : Colors.grey,
              size: 28,
            ),
            onTap: () {
              task.done = !task.done;
              _box!.putAt(index, task.toMap());
              setState(() {});
            },
            onLongPress: () {
              _box!.deleteAt(index);
              setState(() {});
            },
          ),
        );
      },
    );
  }

  Widget _tasksWidget() {
    return FutureBuilder(
      future: Hive.openBox("tasks"),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          _box = snapshot.data;
          return _todoList();
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  void displayTaskPop() {
    showDialog(
      context: context,
      builder: (BuildContext _context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            "Add a Todo",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: TextField(
            autofocus: true,
            decoration: const InputDecoration(
              hintText: "Enter your task here",
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              if (content != null && content!.trim().isNotEmpty) {
                var task = Task(
                  todo: content!,
                  timeStamp: DateTime.now(),
                  done: false,
                );
                _box!.add(task.toMap());
                setState(() {
                  Navigator.pop(context);
                });
              } else {
                Navigator.pop(context);
              }
            },
            onChanged: (value) {
              setState(() {
                content = value;
              });
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (content != null && content!.trim().isNotEmpty) {
                  var task = Task(
                    todo: content!,
                    timeStamp: DateTime.now(),
                    done: false,
                  );
                  _box!.add(task.toMap());
                  setState(() {
                    Navigator.pop(context);
                  });
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
