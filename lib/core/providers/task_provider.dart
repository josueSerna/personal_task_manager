import 'package:crud_local_storage/core/providers/data_provider.dart';
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tasksProvider = StreamProvider<List<Task>>((ref) {
  return ref.watch(taskRepositoryProvider).watchTasks();
});

final taskByIdProvider = StreamProvider.family<Task, String>((ref, taskId) {
  return ref.watch(taskRepositoryProvider).watchTaskById(taskId);
});
