// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AppSettingsAdapter extends TypeAdapter<AppSettings> {
  @override
  final int typeId = 4;

  @override
  AppSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AppSettings(
      fridayNotificationEnabled: fields[0] as bool,
      fridayNotificationHour: fields[1] as int,
      fridayNotificationMinute: fields[2] as int,
      sundayNotificationEnabled: fields[3] as bool,
      sundayNotificationHour: fields[4] as int,
      sundayNotificationMinute: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, AppSettings obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.fridayNotificationEnabled)
      ..writeByte(1)
      ..write(obj.fridayNotificationHour)
      ..writeByte(2)
      ..write(obj.fridayNotificationMinute)
      ..writeByte(3)
      ..write(obj.sundayNotificationEnabled)
      ..writeByte(4)
      ..write(obj.sundayNotificationHour)
      ..writeByte(5)
      ..write(obj.sundayNotificationMinute);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
