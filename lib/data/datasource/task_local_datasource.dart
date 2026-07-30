import 'package:crud_local_storage/data/model/task_model.dart';
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:hive/hive.dart';

class TaskLocalDataSource {
  final Box<TaskModel> taskBox;

  TaskLocalDataSource({required this.taskBox});

  Future<void> createTask(TaskModel task) async {
    await taskBox.put(task.id, task);
  }

  Future<void> updateTask(TaskModel task) async {
    if (!taskBox.containsKey(task.id)) {
      throw Exception('Tarea no encontrada');
    }

    await taskBox.put(task.id, task);
  }

  Future<void> updateTaskStatus(String taskId, TaskStatus status) async {
    final task = taskBox.get(taskId);

    if (task == null) {
      throw Exception('Tarea no encontrada');
    }

    task.status = status;
    task.updatedAt = DateTime.now();

    await task.save();
  }

  Future<void> deleteTask(String taskId) async {
    await taskBox.delete(taskId);
  }

  Stream<List<TaskModel>> watchAllTasks() async* {
    yield taskBox.values.toList();

    await for (final _ in taskBox.watch()) {
      yield taskBox.values.toList();
    }
  }

  Stream<TaskModel?> watchTask(String taskId) async* {
    yield taskBox.get(taskId);

    await for (final _ in taskBox.watch(key: taskId)) {
      yield taskBox.get(taskId);
    }
  }
}
