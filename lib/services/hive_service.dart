import 'package:hive/hive.dart';
import 'package:intro_proj/enums/task_status.dart';
import 'package:intro_proj/models/task_model.dart';
import 'package:path_provider/path_provider.dart';

class HiveService {
  static HiveService instance = HiveService._internal();
  HiveService._internal();

  late Box<TaskModel> _box;

  Future<void> init() async {
    var filepath = await getApplicationDocumentsDirectory();
    Hive.registerAdapter(TaskStatusAdapter());
    Hive.registerAdapter(TaskModelAdapter());
    _box = await Hive.openBox("tasks", path: filepath.path);
  }

  List<TaskModel> get tasks => _box.values.toList();
  Future<void> addTask(TaskModel task) async {
    await _box.add(task);
  }

  Future<void> editTask(TaskModel task, int index) async {
    await _box.putAt(index, task);
  }

  Future<void> deleteTask(int index) async {
    await _box.deleteAt(index);
  }
}
