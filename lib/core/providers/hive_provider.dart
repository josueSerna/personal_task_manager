import 'package:crud_local_storage/data/model/task_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final taskBoxProvider = Provider<Box<TaskModel>>((ref) {
  throw UnimplementedError('TaskBox debe ser inicializada en main');
});
