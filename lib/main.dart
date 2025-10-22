import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'Home.dart';
import 'add.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('todoBox');

  runApp(DevicePreview(
    enabled: true, // فعل المعاينة
    builder: (context) => const MyApp(), // تطبيقك هنا
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/add': (context) => AddTaskPage(),
      },
    );
  }
}
