import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';
import 'package:project_coursera/home_screen.dart';
import 'package:project_coursera/providers/expense_provider.dart';
import 'package:project_coursera/category_managment_screen.dart';
import 'package:project_coursera/tag_managment_screen.dart';

late LocalStorage localStorage;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  runApp(MyApp(localStorage: localStorage));
}

Future<void> initLocalStorage() async {
  localStorage = LocalStorage('expenses.json');
  await localStorage.ready;
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;
  const MyApp({super.key, required this.localStorage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ExpenseProvider(localStorage),
        ),
      ],
      child: MaterialApp(
        title: 'Expense Tracker',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/manage_categories': (context) => const CategoryManagmentScreen(),
          '/manage_tags': (context) => const TagManagmentScreen(),
        },
      ),
    );
  }
}
