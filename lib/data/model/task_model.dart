// data/model/task_model.dart
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

class TaskModel extends HiveObject {
  String id;
  String title;
  String description;
  TaskStatus status;
  DateTime createdAt;
  DateTime updatedAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskModel.create({
    required String title,
    required String description,
  }) {
    final now = DateTime.now();
    return TaskModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      status: TaskStatus.pending,
      createdAt: now,
      updatedAt: now,
    );
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      status: task.status,
      createdAt: task.createdAt,
      updatedAt: task.updatedAt,
    );
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      status: status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
