import 'package:crud_local_storage/domain/entities/task.dart';

abstract class TaskRepository {
  Stream<List<Task>> watchTasks();

  Stream<Task> watchTaskById(String taskId);

  Future<void> createTask({required String title, required String description});

  Future<void> editTask({
    required String taskId,
    required String title,
    required String description,
  });

  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  });

  Future<void> deleteTask(String taskId);
}
