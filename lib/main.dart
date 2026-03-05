import 'package:flutter/material.dart';
import 'data/repositories/tasks_repository.dart';
import 'data/services/quote_service.dart';
import 'view_models/app_view_model.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = AppViewModel(TasksRepository(), QuoteService());
    vm.init();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spisok zada4',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 201, 22, 126)),
        useMaterial3: true,
      ),
      home: MainShell(vm: vm),
    );
  }
}