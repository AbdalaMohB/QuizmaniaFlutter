import 'package:hive/hive.dart';
import 'package:intro_proj/enums/task_status.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel {
  @HiveField(0)
  DateTime startingDate;
  @HiveField(1)
  DateTime? endDate;
  @HiveField(2)
  String title;
  @HiveField(3)
  String? desc;
  @HiveField(4)
  TaskStatus status;
  @HiveField(5)
  String assignedTo;

  TaskModel({
    required this.startingDate,
    required this.title,
    required this.status,
    this.endDate,
    this.assignedTo = "You",
    this.desc,
  });
}
