// presentation/pages/home_page.dart
import 'package:crud_local_storage/core/providers/task_provider.dart';
import 'package:crud_local_storage/presentation/widget/empty_state.dart';
import 'package:crud_local_storage/presentation/widget/task_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Tareas'), centerTitle: true),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.pushNamed('createTask'),
        icon: const Icon(Icons.add),
        label: const Text('Nueva Tarea'),
      ),
      body: tasksAsync.when(
        data: (tasks) {
          if (tasks.isEmpty) {
            return const EmptyState(
              icon: Icons.task_alt,
              title: 'No hay tareas',
              subtitle: 'Presiona el botón + para crear tu primera tarea',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskCard(
                task: task,
                onTap: () {
                  context.pushNamed(
                    'taskDetail',
                    pathParameters: {'taskId': task.id},
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(tasksProvider),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
