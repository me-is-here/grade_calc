// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../modules/GradeScale.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GradeScaleAdapter extends TypeAdapter<GradeScale> {
  @override
  final typeId = 2;

  @override
  GradeScale read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GradeScale(
      name: fields[0] as String,
      scale: (fields[1] as Map).cast<String, double>(),
      id: fields[2] as String,
      incompleteGrade: fields[3] as String,
      passOnlyGrade: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, GradeScale obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.scale)
      ..writeByte(2)
      ..write(obj.id)
      ..writeByte(3)
      ..write(obj.incompleteGrade)
      ..writeByte(4)
      ..write(obj.passOnlyGrade);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GradeScaleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
