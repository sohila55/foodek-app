// Dart
// packages
// flutter
import 'package:flutter/material.dart';
// internal
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/food_item_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final textScale = MediaQuery.of(context).textScaler;
    //style: TextStyle(fontSize: textScale.scale(22)),

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image(
                image: const AssetImage('assets/images/classic_burger.jpg'),
                fit: BoxFit.cover,
                height: isLandScape ? size.height * 0.5 : size.height * 0.23,
                width: isLandScape ? size.width * 0.7 : size.width,
              ),
            ),

            SizedBox(height: size.height * 0.04),

            ///////// if (Platform.isAndroid) const Text('Classic Burger'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isLandScape ? 4 : 2,
                mainAxisSpacing: size.height * 0.02,
                crossAxisSpacing: size.width * 0.02,
              ),
              itemCount: food.length,
              itemBuilder: (context, index) {
                return FoodItemWidget(foodIndex: index);
              },
            ),
          ],
        ),
      ),
    );
  }
}
