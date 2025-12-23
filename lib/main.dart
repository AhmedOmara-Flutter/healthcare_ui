import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare_ui/shared/styles/colors.dart';

import 'modules/login/login_screen.dart';

void main() {
  //DioHelper.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: ColorManager.grey,
        appBarTheme: AppBarTheme(
          backgroundColor: ColorManager.grey,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: ColorManager.grey,
            systemNavigationBarColor: ColorManager.grey,
          ),
        ),
      ),
      home: LoginScreen(),
    );
  }
}
