import 'package:crud_local_storage/core/providers/data_provider.dart';
import 'package:crud_local_storage/core/providers/task_provider.dart';
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:crud_local_storage/presentation/widget/status_pill.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TaskDetailScreen extends ConsumerWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskByIdProvider(taskId));

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Tarea')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.pushNamed('editTask', pathParameters: {'taskId': taskId});
        },
        icon: const Icon(Icons.edit),
        label: const Text('Editar'),
      ),
      body: taskAsync.when(
        data: (task) => _buildTaskDetail(context, ref, task),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(error.toString())),
      ),
    );
  }

  Widget _buildTaskDetail(BuildContext context, WidgetRef ref, Task task) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              StatusPill(status: task.status),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            'Descripción',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(task.description),

          const SizedBox(height: 24),

          _buildInfoRow(
            Icons.calendar_today,
            'Creado',
            dateFormat.format(task.createdAt),
          ),

          const SizedBox(height: 12),

          _buildInfoRow(
            Icons.update,
            'Actualizado',
            dateFormat.format(task.updatedAt),
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final newStatus = task.status == TaskStatus.completed
                    ? TaskStatus.pending
                    : TaskStatus.completed;

                await ref
                    .read(taskRepositoryProvider)
                    .updateStatus(taskId: task.id, status: newStatus);
              },
              icon: Icon(
                task.status == TaskStatus.completed
                    ? Icons.refresh
                    : Icons.check_circle,
              ),
              label: Text(
                task.status == TaskStatus.completed
                    ? 'Marcar como Pendiente'
                    : 'Marcar como Completado',
              ),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showDeleteDialog(context, ref, task),
              icon: const Icon(Icons.delete, color: Colors.red),
              label: const Text(
                'Eliminar Tarea',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 8),
        Text("$label: "),
        Expanded(child: Text(value)),
      ],
    );
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref, Task task) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: Text('¿Deseas eliminar "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(taskRepositoryProvider).deleteTask(task.id);

              if (!context.mounted) return;

              context.pop();
              context.goNamed('home');
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
