import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_proj/enums/task_status.dart';
import 'package:intro_proj/models/task_model.dart';
import 'package:intro_proj/components/app_checkbox.dart';
import 'package:intro_proj/components/app_dropdown.dart';
import 'package:intro_proj/components/app_radiobutton.dart';
import 'package:intro_proj/components/auto_expanded.dart';
import 'package:intro_proj/components/text_field.dart';

class TaskScreen extends StatefulWidget {
  DateTime? dt1;
  DateTime? dt2;
  bool isDone = false;
  bool currentlyRunning = false;
  int radioValue = 1;
  TaskStatus? status;
  TaskModel? defaultTask;
  final Function(TaskModel task) addTask;
  bool datesAreInvalid() {
    return (dt1!.compareTo(dt2!) > 0);
  }

  TaskScreen({super.key, required this.addTask, this.defaultTask}) {
    if (defaultTask != null) {
      dt1 = defaultTask!.startingDate;
      dt2 = defaultTask!.endDate;
      if (dt2 != null) currentlyRunning = true;
      status = defaultTask!.status;
      if (defaultTask!.assignedTo != "You") radioValue = 2;
    }
  }
  @override
  State<StatefulWidget> createState() {
    return _TaskScreenState();
  }
}

class _TaskScreenState extends State<TaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _assignmentController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _assignmentController.dispose();
    super.dispose();
  }

  Widget getDecorationStatus() {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                widget.status = TaskStatus.pending;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(13),
                color: Color(0xFFE1F3FE),
              ),
              child: Padding(
                padding: EdgeInsets.all(11),
                child: Text(
                  "Pending",
                  style: TextStyle(color: Color(0xFF1C4681)),
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                widget.status = TaskStatus.done;
              });
            },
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

          GestureDetector(
            onTap: () {
              setState(() {
                widget.status = TaskStatus.notStarted;
              });
            },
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
          GestureDetector(
            onTap: () {
              setState(() {
                widget.status = TaskStatus.cancelled;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(13),
                color: Color(0xFFFEDFD7),
              ),
              child: Padding(
                padding: EdgeInsets.all(11),
                child: Text(
                  "Cancelled",
                  style: TextStyle(color: Color(0xFF221A1A)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    if (widget.defaultTask != null) {
      _titleController.text = widget.defaultTask!.title;
      _descController.text = widget.defaultTask!.desc ?? "";
      _assignmentController.text = widget.defaultTask!.assignedTo;
    }
    if (widget.radioValue == 2) {
      _assignmentController.text = widget.defaultTask!.assignedTo;
    }
    super.initState();
  }

  AppBar getTaskAppBar(String title) {
    return AppBar(
      title: Text(title, style: TextStyle(fontFamily: "Oswald")),
    );
  }

  Widget getTaskBody() {
    return Form(
      autovalidateMode: AutovalidateMode.always,
      key: _formKey,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Task",
                style: GoogleFonts.roboto(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              TaskFormField.basic(
                title: "Task Title",
                maxLines: 1,
                controller: _titleController,
                value: widget.defaultTask != null
                    ? widget.defaultTask!.title
                    : "",
                validator: (v) {
                  if (v == null || v.trim() == "") {
                    return "Title is Required";
                  } else {
                    return null;
                  }
                },
              ),
              TaskFormField.basic(
                title: "Description",
                maxLines: 5,
                controller: _descController,
                value: widget.defaultTask != null
                    ? widget.defaultTask!.desc
                    : "",
                validator: (v) {
                  if (v == null || v.trim() == "") {
                    return null;
                  } else if (v.length < 20) {
                    return "Description is too Short";
                  }
                  return null;
                },
              ),
              TaskFormField.selectDate(
                title: "From",
                prefixIcon: Icon(Icons.calendar_month),
                onDatePicked: (it) {
                  setState(() {
                    widget.dt1 = it;
                  });
                },
                value: widget.dt1 != null
                    ? "${widget.dt1?.year}/${widget.dt1?.month}/${widget.dt1?.day}"
                    : null,
                validator: (v) {
                  if (widget.dt1 == null) {
                    return "Starting Date is a Required Field";
                  } else if (widget.dt2 != null && widget.datesAreInvalid()) {
                    return "Starting Date Cannot be After End Date";
                  }
                  return null;
                },
              ),
              FormField(
                builder: (field) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppCheckbox(
                        padding: EdgeInsets.only(top: 20),
                        label: Icon(Icons.timer),
                        onChange: (v) {
                          widget.currentlyRunning = v ?? false;
                          if (widget.currentlyRunning == false) {
                            widget.dt2 = null;
                          }
                          setState(() {});
                        },
                        initState: widget.currentlyRunning,
                      ),
                      if (field.hasError)
                        Padding(
                          padding: EdgeInsets.zero,
                          child: Text(
                            "Task cannot be running and not started",
                            style: GoogleFonts.roboto(color: Colors.red),
                          ),
                        ),
                    ],
                  );
                },
                validator: (v) {
                  if (widget.currentlyRunning &&
                      widget.status == TaskStatus.notStarted) {
                    return " ";
                  }
                  return null;
                },
              ),
              if (widget.currentlyRunning)
                TaskFormField.selectDate(
                  title: "To",
                  prefixIcon: Icon(Icons.calendar_month),
                  onDatePicked: (it) {
                    setState(() {
                      widget.dt2 = it;
                    });
                  },
                  value: widget.dt2 != null
                      ? "${widget.dt2?.year}/${widget.dt2?.month}/${widget.dt2?.day}"
                      : null,
                  validator: (v) {
                    if (widget.dt1 != null &&
                        widget.dt2 != null &&
                        widget.datesAreInvalid()) {
                      return "End Date Cannot be Before Starting Date";
                    }
                    return null;
                  },
                ),
              Column(
                children: [
                  AppDropdown<TaskStatus>.builder(
                    validator: (v) {
                      if (v == null) {
                        return "Status is a Required Field";
                      }
                      return null;
                    },
                    title: "Status",
                    builder: (item, index) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item.name),
                      );
                    },
                    initialValue: widget.status ?? TaskStatus.pending,
                    data: TaskStatus.values,
                    onSelect: (it) {
                      widget.status = it;
                      if (widget.status == TaskStatus.notStarted) {
                        setState(() {
                          widget.dt2 = null;
                          widget.currentlyRunning = false;
                        });
                      }
                    },
                  ),
                  getDecorationStatus(),
                  AppRadioList(
                    initialValue: widget.radioValue == 2 ? 2 : 1,
                    labels: [Text("You"), Text("Not")],
                    onChanged: (v) {
                      widget.radioValue = v ?? 1;
                      setState(() {
                        _assignmentController.text = "";
                      });
                    },
                  ),
                  if (widget.radioValue == 2)
                    TaskFormField.basic(
                      title: "Name",
                      maxLines: 1,
                      controller: _assignmentController,
                      validator: (v) {
                        if (v == null || v.trim() == "") {
                          return "You Cannot Assign Task to Nobody";
                        }
                        return null;
                      },
                    ),
                  expandedHorizontal(
                    child: MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final TaskModel task = TaskModel(
                            title: _titleController.text.trim(),
                            desc: _descController.text.trim(),
                            startingDate: widget.dt1 ?? DateTime.now(),
                            endDate: widget.dt2,
                            status: widget.status ?? TaskStatus.notStarted,
                            assignedTo: widget.radioValue == 1
                                ? "You"
                                : _assignmentController.text.trim(),
                          );
                          widget.addTask(task);
                          Navigator.pop(context);
                        }
                      },
                      color: Colors.blue,
                      child: Text(
                        widget.defaultTask == null ? "Add Task" : "Edit Task",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  // expandedHorizontal(
                  // child: ElevatedButton(onPressed: () {}, child: Text("Hello")),
                  //),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: getTaskBody());
  }
}
