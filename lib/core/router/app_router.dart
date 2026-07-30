import 'package:crud_local_storage/presentation/screen/create_task_screen.dart';
import 'package:crud_local_storage/presentation/screen/home_screen.dart';
import 'package:crud_local_storage/presentation/screen/task_detail_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'task/:taskId',
          name: 'taskDetail',
          builder: (context, state) {
            final taskId = state.pathParameters['taskId']!;
            return TaskDetailScreen(taskId: taskId);
          },
          routes: [
            GoRoute(
              path: 'edit',
              name: 'editTask',
              builder: (context, state) {
                final taskId = state.pathParameters['taskId']!;
                return CreateTaskScreen(taskId: taskId);
              },
            ),
          ],
        ),
        GoRoute(
          path: 'create',
          name: 'createTask',
          builder: (context, state) => const CreateTaskScreen(),
        ),
      ],
    ),
  ],
);
