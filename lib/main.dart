// main.dart
import 'package:crud_local_storage/core/providers/hive_provider.dart';
import 'package:crud_local_storage/core/router/app_router.dart';
import 'package:crud_local_storage/data/adapters/task_model_adapter.dart';
import 'package:crud_local_storage/data/adapters/task_status_adapter.dart';
import 'package:crud_local_storage/data/model/task_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  Hive.registerAdapter(TaskStatusAdapter());

  final taskBox = await Hive.openBox<TaskModel>('tasksBox');

  runApp(
    ProviderScope(
      overrides: [taskBoxProvider.overrideWithValue(taskBox)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CRUD Local Storage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      routerConfig: appRouter,
    );
  }
}
