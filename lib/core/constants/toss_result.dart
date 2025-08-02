import 'package:hive/hive.dart';
part 'toss_result.g.dart';
@HiveType(typeId: 1)
enum TossResult {
  @HiveField(0)
  buy,
  @HiveField(1)
  dontBuy,
  @HiveField(2)
  none,
}
