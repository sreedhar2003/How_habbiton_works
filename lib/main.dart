import 'package:flutter/material.dart';
import 'package:how_it_work_screen/screens/how_it_work_screen/controller/how_it_work_controller.dart';
import 'package:how_it_work_screen/screens/how_it_work_screen/screen/how_it_work_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => HowItWorkController(),
    )
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HowItWorkScreen(),
    );
  }
}
