import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:rythm/features/Tasks/view/task.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('en', null); // Initialize for English locale
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AddTask(),
    );
  }
}
