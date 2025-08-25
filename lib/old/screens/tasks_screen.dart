import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_proj/enums/task_status.dart';
import 'package:intro_proj/models/task_model.dart';
import 'package:intro_proj/screens/add_task_screen.dart';
import 'package:intro_proj/services/hive_service.dart';

Widget decor(TaskStatus t) {
  Map<TaskStatus, GestureDetector> m = {
    TaskStatus.pending: GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(13),
          color: Color(0xFFE1F3FE),
        ),
        child: Padding(
          padding: EdgeInsets.all(11),
          child: Text("Pending", style: TextStyle(color: Color(0xFF1C4681))),
        ),
      ),
    ),
    TaskStatus.done: GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(13),
          color: Color(0xFFC9F9EE),
        ),
        child: Padding(
          padding: EdgeInsets.all(11),
          child: Text("Done", style: TextStyle(color: Color(0xFF2B7347))),
        ),
      ),
    ),
    TaskStatus.notStarted: GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(13),
          color: Color(0xFFFFECD7),
        ),
        child: Padding(
          padding: EdgeInsets.all(11),
          child: Text(
            "Not Started",
            style: TextStyle(color: Color(0xFF313133)),
          ),
        ),
      ),
    ),
    TaskStatus.cancelled: GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(13),
          color: Color(0xFFFEDFD7),
        ),
        child: Padding(
          padding: EdgeInsets.all(11),
          child: Text("Cancelled", style: TextStyle(color: Color(0xFF221A1A))),
        ),
      ),
    ),
  };
  return m[t]!;
}

class TaskWidget extends StatelessWidget {
  final TaskModel task;

  final Function onEditPressed;

  final Function onDeletePressed;

  const TaskWidget({
    super.key,
    required this.task,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  String _getDate(DateTime? date) {
    return date != null ? "${date.year}/${date.month}/${date.day}" : "?";
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(
        Object.hash(
          task.title,
          task.status,
          task.startingDate,
          task.hashCode,
        ).toString(),
      ),
      background: Container(
        color: Colors.deepOrange,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.only(left: 10),
              child: Icon(Icons.delete, color: Colors.white),
            ),
          ],
        ),
      ),
      secondaryBackground: Container(
        color: Colors.deepOrange,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(Icons.delete, color: Colors.white),
            ),
          ],
        ),
      ),
      onDismissed: (dcb) {
        onDeletePressed();
      },
      child: Card(
        margin: EdgeInsets.all(10),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    task.title,
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 9),
                child: Text(
                  "${task.desc}",
                  style: GoogleFonts.roboto(),
                  maxLines: 1,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.calendar_month),
                  SizedBox(width: 5),
                  Text(_getDate(task.startingDate)),
                  Text(" - "),
                  Text(_getDate(task.endDate)),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.person),
                  Text(task.assignedTo, style: GoogleFonts.roboto()),
                  Spacer(),
                  decor(task.status),
                  IconButton(
                    onPressed: () {
                      onEditPressed();
                    },
                    icon: Icon(Icons.edit),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TaskListScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TaskListScreenState();
  }
}

class _TaskListScreenState extends State<TaskListScreen> {
  late List<TaskModel> _tasks;
  @override
  void initState() {
    _tasks = HiveService.instance.tasks;
    super.initState();
  }

  Future<void> _addTask(TaskModel task) async {
    await HiveService.instance.addTask(task);
    setState(() {
      _tasks.add(task);
    });
  }

  Future<void> _editTask(int index, TaskModel task) async {
    await HiveService.instance.editTask(task, index);
    setState(() {
      _tasks[index] = task;
    });
  }

  Future<void> _deleteTask(int index) async {
    await HiveService.instance.deleteTask(index);
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightBlue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return TaskScreen(
                  addTask: (task) async {
                    await _addTask(task);
                  },
                );
              },
            ),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Visibility(
        visible: _tasks.isNotEmpty,
        replacement: Center(
          child: Text(
            "No Tasks Available",
            style: GoogleFonts.roboto(fontSize: 35),
          ),
        ),
        child: ListView.builder(
          itemCount: _tasks.length,
          itemBuilder: (context, index) {
            return TaskWidget(
              task: _tasks[index],
              onEditPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return TaskScreen(
                        defaultTask: _tasks[index],
                        addTask: (t) async {
                          await _editTask(index, t);
                        },
                      );
                    },
                  ),
                );
              },
              onDeletePressed: () async {
                await _deleteTask(index);
              },
            );
          },
        ),
      ),
    );
  }
}
