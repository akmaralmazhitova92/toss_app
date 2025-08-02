// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'toss_result.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TossResultAdapter extends TypeAdapter<TossResult> {
  @override
  final int typeId = 1;

  @override
  TossResult read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TossResult.buy;
      case 1:
        return TossResult.dontBuy;
      case 2:
        return TossResult.none;
      default:
        return TossResult.buy;
    }
  }

  @override
  void write(BinaryWriter writer, TossResult obj) {
    switch (obj) {
      case TossResult.buy:
        writer.writeByte(0);
        break;
      case TossResult.dontBuy:
        writer.writeByte(1);
        break;
      case TossResult.none:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TossResultAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
