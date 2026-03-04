import 'package:diplom/Theme/app_colors.dart';
import 'package:diplom/widgets/example.dart';
import 'package:diplom/widgets/info_product/info_product_widget.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yosef',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.mainDarkBlue,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.mainDarkBlue,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.blueGrey,
        ),

        
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      home: const InfoProductWidget(),
      //home: Example(),
    );
  }
}

