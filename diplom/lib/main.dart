import 'package:diplom/Theme/app_colors.dart';
import 'package:diplom/widgets/auth/auth_widget.dart';
import 'package:diplom/widgets/example.dart';
import 'package:diplom/widgets/info_product/info_product_widget.dart';
import 'package:diplom/widgets/main_screen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yosef',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en'),
        Locale('ru'),
      ],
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
      initialRoute: '/auth',
      routes: <String, WidgetBuilder>{
        '/auth': (context) => const AuthWidget(),
        '/main_screen': (context) => const MainScreenWidget(),
      },
      //home: const InfoProductWidget(),
      //home: const AuthWidget(),
      //home: Example(),
    );
  }
}

