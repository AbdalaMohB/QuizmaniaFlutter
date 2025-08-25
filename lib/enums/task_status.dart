import 'package:hive/hive.dart';

part 'task_status.g.dart';

@HiveType(typeId: 0)
enum TaskStatus {
  @HiveField(0)
  cancelled,
  @HiveField(1)
  pending,
  @HiveField(2)
  done,
  @HiveField(3)
  notStarted;

  String get name {
    switch (this) {
      case TaskStatus.cancelled:
        return "Cancelled";
      case TaskStatus.pending:
        return "Pending";
      case TaskStatus.done:
        return "Done";
      default:
        return "Not Started";
    }
  }
}
