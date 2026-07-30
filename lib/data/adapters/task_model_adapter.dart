// data/model/task_model_adapter.dart
import 'package:crud_local_storage/data/model/task_model.dart';
import 'package:crud_local_storage/domain/entities/task.dart';
import 'package:hive/hive.dart';

class TaskModelAdapter extends TypeAdapter<TaskModel> {
  @override
  final int typeId = 0;

  @override
  TaskModel read(BinaryReader reader) {
    // Leemos los campos en el mismo orden que los escribimos
    final numOfFields = reader.readByte();

    // Almacena los campos
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      final fieldIndex = reader.readByte();

      // Se lee segun el tipo del campo
      switch (fieldIndex) {
        case 0:
          fields[0] = reader.readString();
          break;
        case 1:
          fields[1] = reader.readString();
          break;
        case 2:
          fields[2] = reader.readString();
          break;
        case 3:
          fields[3] = TaskStatus.values[reader.readByte()];
          break;
        case 4:
          fields[4] = DateTime.fromMillisecondsSinceEpoch(reader.readInt());
          break;
        case 5:
          fields[5] = DateTime.fromMillisecondsSinceEpoch(reader.readInt());
          break;
        default:
          reader.readByte();
      }
    }

    return TaskModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      status: fields[3] as TaskStatus,
      createdAt: fields[4] as DateTime,
      updatedAt: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, TaskModel obj) {
    // Numero de campos que tiene el modelo
    writer.writeByte(6);

    //Cada campo del modelo con su indice

    writer.writeByte(0);
    writer.writeString(obj.id);

    writer.writeByte(1);
    writer.writeString(obj.title);

    writer.writeByte(2);
    writer.writeString(obj.description);

    writer.writeByte(3);
    writer.writeByte(obj.status.index);

    writer.writeByte(4);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);

    writer.writeByte(5);
    writer.writeInt(obj.updatedAt.millisecondsSinceEpoch);
  }
}
