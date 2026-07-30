import 'package:crud_local_storage/core/providers/hive_provider.dart';
import 'package:crud_local_storage/data/datasource/task_local_datasource.dart';
import 'package:crud_local_storage/data/repositories/task_repository_impl.dart';
import 'package:crud_local_storage/domain/repositories/task_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskLocalDataSourceProvider = Provider<TaskLocalDataSource>((ref) {
  final taskBox = ref.watch(taskBoxProvider);
  return TaskLocalDataSource(taskBox: taskBox);
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final dataSource = ref.watch(taskLocalDataSourceProvider);
  return TaskRepositoryImpl(dataSource: dataSource);
});
