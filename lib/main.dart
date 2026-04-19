import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/expense.dart';
import 'providers/expense_provider.dart';
import 'screens/add_expense/add_expense_screen.dart';
import 'screens/expense_detail/expense_detail_screen.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ExpenseProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Gestión de Gastos',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        ),
        home: const HomeScreen(),
        routes: {
          '/add-expense': (context) => const AddExpenseScreen(),
          '/expense-detail': (context) {
            final expense =
            ModalRoute.of(context)!.settings.arguments as Expense;
            return ExpenseDetailScreen(expense: expense);
          },
        },
      ),
    );
  }
}