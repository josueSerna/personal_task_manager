// presentation/widgets/status_pill.dart
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:flutter/material.dart';

class StatusPill extends StatelessWidget {
  final TaskStatus status;

  const StatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == TaskStatus.completed;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isCompleted
            ? Colors.green.withValues(alpha: 0.2)
            : Colors.orange.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompleted ? Colors.green : Colors.orange,
          width: 1.5,
        ),
      ),
      child: Text(
        isCompleted ? 'Completado' : 'Pendiente',
        style: TextStyle(
          color: isCompleted ? Colors.green[700] : Colors.orange[700],
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
