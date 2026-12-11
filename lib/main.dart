import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:pocket_plan/providers/task_provider.dart';
import 'package:pocket_plan/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:pocket_plan/theme/app_theme.dart';
import 'package:hive/hive.dart';
import 'package:pocket_plan/services/stroage_service.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('task');
  await TaskStorage.init();
  runApp(
   ChangeNotifierProvider(
  create: (context) => TaskProvider()..loadTasks(),
  child: const  MyApp(),
),
  );
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pocket Plan',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}