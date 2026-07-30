import 'package:crud_local_storage/data/datasource/task_local_datasource.dart';
import 'package:crud_local_storage/data/model/task_model.dart';
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:crud_local_storage/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource dataSource;

  TaskRepositoryImpl({required this.dataSource});

  @override
  Stream<List<Task>> watchTasks() {
    return dataSource.watchAllTasks().map(
      (models) => models.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Stream<Task> watchTaskById(String taskId) {
    return dataSource.watchTask(taskId).map((model) {
      if (model == null) {
        throw Exception('Tarea no encontrada');
      }

      return model.toEntity();
    });
  }

  @override
  Future<void> createTask({
    required String title,
    required String description,
  }) async {
    final task = TaskModel.create(title: title, description: description);

    await dataSource.createTask(task);
  }

  @override
  Future<void> editTask({
    required String taskId,
    required String title,
    required String description,
  }) async {
    final existingTask = await dataSource.watchTask(taskId).first;

    if (existingTask == null) {
      throw Exception('Tarea no encontrada');
    }

    final updatedTask = TaskModel(
      id: existingTask.id,
      title: title,
      description: description,
      status: existingTask.status,
      createdAt: existingTask.createdAt,
      updatedAt: DateTime.now(),
    );

    await dataSource.updateTask(updatedTask);
  }

  @override
  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    await dataSource.updateTaskStatus(taskId, status);
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await dataSource.deleteTask(taskId);
  }
}
