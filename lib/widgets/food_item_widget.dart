import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/secondary_buttons/favorite_button.dart';

/////// the class contain the way should appearing the item in the home page  ////
class FoodItemWidget extends StatelessWidget {
  const FoodItemWidget({
    super.key,
    required this.foodIndex,
    required this.onTap,
    required this.filteredfood,
  });
  final int foodIndex;
  final VoidCallback onTap;
  final List<FoodItem> filteredfood;

  @override
  Widget build(BuildContext context) {
    final targetedIndex = food.indexOf(filteredfood[foodIndex]);

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        ////// layoutbuiler is a widget that allows you to build a layout based on the available space
        ///
        ///The LayoutBuilder widget is a special widget in Flutter that builds its child based on the parent’s size constraints.
        ///
        ///  It helps you make responsive UIs — that is, designs that automatically adjust
        ///
        /// to different screen sizes, orientations, or containers.
        child: LayoutBuilder(
          builder: (context, constraints) => Column(
            //// // return a widget tree depending on constraints
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: constraints.maxHeight * 0.01),

              Stack(
                alignment: Alignment.topCenter,

                children: [
                  Image.asset(
                    filteredfood[foodIndex].imageUrl,
                    height: constraints.maxHeight * 0.4,
                    fit: BoxFit.cover,
                  ),

                  Align(
                    alignment: Alignment.topRight,

                    child: FavoriteButton(
                      foodIndex: targetedIndex,
                      height: constraints.maxHeight * 0.2,
                      width: constraints.maxWidth * 0.3,
                    ),
                  ),
                ],
              ),
              SizedBox(height: constraints.maxHeight * 0.05),
              SizedBox(
                height: constraints.maxHeight * 0.15,
                child: FittedBox(
                  child: Text(
                    filteredfood[foodIndex].name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: constraints.maxHeight * 0.05),
              SizedBox(
                height: constraints.maxHeight * 0.15,

                //// fitted box is a widget that scales and positions its child within itself according to fit
                child: FittedBox(
                  child: Text(
                    /// toStringAsFixed is a method that returns a string representation of
                    /// the number rounded to the specified number of decimal places
                    '\$ ${filteredfood[foodIndex].price.toStringAsFixed(1)}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
