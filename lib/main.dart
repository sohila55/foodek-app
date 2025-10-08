import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/bottom_navigation_bar.dart';
import 'package:food_delivery_app/pages/food_item_details.dart';

void main() {
  ///////// ti initialize the systemchrome ////////////////
  // WidgetsFlutterBinding.ensureInitialized();
  //////////////// to controll in application movement verticall or horozintal //////////////////
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => const CustomBottomNavigationBar(),
        FoodItemDetails.routeName: (context) => const FoodItemDetails(),
      },
    );
  }
}
