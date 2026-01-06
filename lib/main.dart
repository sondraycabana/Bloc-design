import 'package:bloc_design/feature/auth/presentation/pages/login_page.dart';
import 'package:bloc_design/feature/auth/presentation/pages/register_page.dart';
import 'package:flutter/material.dart';

import 'feature/auth/domain/repositories/auth_repositories.dart';
import 'injection.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  print(sl.isRegistered<AuthRepository>());
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: LoginPage(),
      home: LoginPage(),
    );
  }
}

