import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart';
import 'package:toss_app/features/onboarding/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TransactionModelAdapter()); 
  Hive.registerAdapter(TossResultAdapter()); 
  await Hive.openBox<TransactionModel>('transactions');
  await Hive.openBox('appSettings'); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
   Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TransactionProvider(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'SF Pro',
          scaffoldBackgroundColor: const Color(0xFF000000),
        ),
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}