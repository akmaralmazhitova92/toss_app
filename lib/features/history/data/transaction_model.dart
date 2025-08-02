import 'package:hive/hive.dart';
import 'package:toss_app/core/constants/toss_result.dart';
part 'transaction_model.g.dart';
@HiveType(typeId: 0)
class TransactionModel extends HiveObject {
  @HiveField(0)
  final String description;
  @HiveField(1)
  final String price;
  @HiveField(2)
  final TossResult tossResult;
  @HiveField(3)
  final DateTime date;
  @HiveField(4)
  final TossResult userChoice; 

  TransactionModel({
    required this.description,
    required this.price,
    required this.tossResult,
    required this.date, 
    required this.userChoice,
  });
}