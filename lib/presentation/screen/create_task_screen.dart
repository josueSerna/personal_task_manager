import 'package:crud_local_storage/core/providers/data_provider.dart';
import 'package:crud_local_storage/core/providers/task_provider.dart';
import 'package:crud_local_storage/presentation/widget/task_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CreateTaskScreen extends ConsumerWidget {
  final String? taskId;

  const CreateTaskScreen({super.key, this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEditing = taskId != null;

    final taskAsync = isEditing ? ref.watch(taskByIdProvider(taskId!)) : null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Editar Tarea' : 'Nueva Tarea')),
      body: isEditing
          ? taskAsync!.when(
              data: (task) => _buildForm(context, ref, task),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text(error.toString())),
            )
          : _buildForm(context, ref, null),
    );
  }

  Widget _buildForm(BuildContext context, WidgetRef ref, dynamic task) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: TaskForm(
        task: task,
        onSubmit: (title, description) async {
          if (taskId != null) {
            await ref
                .read(taskRepositoryProvider)
                .editTask(
                  taskId: taskId!,
                  title: title,
                  description: description,
                );
          } else {
            await ref
                .read(taskRepositoryProvider)
                .createTask(title: title, description: description);
          }

          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                taskId != null
                    ? 'Tarea actualizada exitosamente'
                    : 'Tarea creada exitosamente',
              ),
              backgroundColor: Colors.green,
            ),
          );

          context.pop();
        },
      ),
    );
  }
}
