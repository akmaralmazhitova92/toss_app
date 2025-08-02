
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];
  late final Box<TransactionModel> _transactionBox;

  TransactionProvider() {
    _transactionBox = Hive.box<TransactionModel>('transactions');
    _transactions = _transactionBox.values.toList();
  }

  List<TransactionModel> get transactions => _transactions;

  void addTransaction(TransactionModel transaction) {
    _transactionBox.add(transaction); 
    _transactions = _transactionBox.values.toList(); 
    notifyListeners();
  }

  void updateTransaction(TransactionModel oldTransaction, TransactionModel newTransaction) {
    final index = _transactionBox.values.toList().indexOf(oldTransaction);
    if (index != -1) {
      _transactionBox.putAt(index, newTransaction); 
      _transactions = _transactionBox.values.toList(); 
      notifyListeners();
    }
  }

  void deleteTransaction(TransactionModel transaction) {
    final index = _transactionBox.values.toList().indexOf(transaction);
    if (index != -1) {
      _transactionBox.deleteAt(index); 
      _transactions = _transactionBox.values.toList(); 
    }
  }
   
   void removeTransaction(TransactionModel transaction) {
    final index = _transactionBox.values.toList().indexOf(transaction);
    if (index != -1) {
      _transactionBox.deleteAt(index); 
      _transactions = _transactionBox.values.toList(); 
      notifyListeners();
    }
  }
}