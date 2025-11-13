// main.dart
import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_app/core/di/injection_container.dart' as di;
import 'package:quiz_app/quiz_app/core/router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false ,
      title: 'Quiz Learning App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      routerConfig: di.getIt<AppRouter>().config(),
    );
  }
}