import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:hive/hive.dart';

class TaskStatusAdapter extends TypeAdapter<TaskStatus> {
  @override
  final int typeId = 1;

  @override
  TaskStatus read(BinaryReader reader) {
    // Esto lee el indice y lo convierte en enum
    final index = reader.readByte();
    return TaskStatus.values[index];
  }

  @override
  void write(BinaryWriter writer, TaskStatus obj) {
    // Escribe el indice del enum
    writer.writeByte(obj.index);
  }
}
