// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekend_summary.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeekendSummaryAdapter extends TypeAdapter<WeekendSummary> {
  @override
  final int typeId = 2;

  @override
  WeekendSummary read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeekendSummary(
      id: fields[0] as String,
      weekendDate: fields[1] as DateTime,
      totalTasks: fields[2] as int,
      completedTasks: fields[3] as int,
      mood: fields[4] as Mood,
      comment: fields[5] as String?,
      taskTitles: (fields[6] as List).cast<String>(),
      completedTaskTitles: (fields[7] as List).cast<String>(),
      createdAt: fields[8] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, WeekendSummary obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.weekendDate)
      ..writeByte(2)
      ..write(obj.totalTasks)
      ..writeByte(3)
      ..write(obj.completedTasks)
      ..writeByte(4)
      ..write(obj.mood)
      ..writeByte(5)
      ..write(obj.comment)
      ..writeByte(6)
      ..write(obj.taskTitles)
      ..writeByte(7)
      ..write(obj.completedTaskTitles)
      ..writeByte(8)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeekendSummaryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
