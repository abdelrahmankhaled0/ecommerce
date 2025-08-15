import 'package:ecommerce/modules/layout_screen/layout_screen.dart';
import 'package:ecommerce/modules/login_screen.dart';
import 'package:ecommerce/modules/register_screen.dart';
import 'package:ecommerce/modules/splash_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // initialRoute: SplashScreen.routeName,
      // routes: {
      //   SplashScreen.routeName : (context) => SplashScreen(),
      //   LoginScreen.routeName : (context) => LoginScreen(),
      //   LayoutScreen.routeName : (context) => LayoutScreen(),
      // },
      debugShowCheckedModeBanner: false,
      home:SplashScreen(),

    );
  }
}
