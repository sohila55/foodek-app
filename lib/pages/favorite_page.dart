import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/pages/food_item_details.dart';
import 'package:food_delivery_app/ui_models/food_details_args.dart';
import 'package:food_delivery_app/widgets/custom_sacondary_button.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  // Filter the food items to only include isFavorite = true using where method
  final foodFavorites = food.where((food) => food.isFavorite == true).toList();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    if (foodFavorites.isEmpty) {
      return Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/empty_state.png',
              fit: BoxFit.cover,
              height: size.height * 0.4,
            ),
            SizedBox(height: size.height * 0.01),
            Text(
              'No favorites yet!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: ListView.builder(
        itemCount: foodFavorites.length,

        itemBuilder: (context, index) => InkWell(
          ////
          onTap: () {
            //// to get the index of the current item in the original food list
            int targetedIndex = food.indexOf(foodFavorites[index]);
            Navigator.of(context)
                .pushNamed(
                  FoodItemDetails.routeName,
                  // here we are passing the index of the food item to the details page
                  arguments: FoodDetailsArgs(foodIndex: targetedIndex),
                )
                .then((value) {
                  setState(() {});
                  debugPrint('Returned value is $value');
                });
          },
          child: Card(
            margin: const EdgeInsets.only(bottom: 20.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 10.0,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    foodFavorites[index].imageUrl,
                    height: isLandScape
                        ? size.height * 0.25
                        : size.height * 0.1,
                    width: isLandScape ? size.width * 0.1 : size.width * 0.15,
                  ),
                  SizedBox(width: isLandScape ? 80 : 40),
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          foodFavorites[index].name,
                          style: TextStyle(
                            fontSize: isLandScape ? 25 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '\$${foodFavorites[index].price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: isLandScape ? 22 : 18,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isLandScape)
                    CustomSecondaryButton(
                      height: size.height * 0.04,
                      width: size.width * 0.09,
                      icon: Icon(
                        Icons.favorite,
                        color: Theme.of(context).primaryColor,
                      ),
                      // iconSize: size.height * 0.035,
                      onTap: () {
                        /// to get the index of the current item in the original food list
                        final targetedItem = foodFavorites[index];
                        int targetedIndex = food.indexOf(targetedItem);
                        setState(() {
                          /// to change isfavorite value in  the item from the original food list
                          food[targetedIndex] = food[targetedIndex].copyWith(
                            isFavorite: false,
                          );

                          ///// to remove the item from the favorite list
                          foodFavorites.remove(targetedItem);
                        });
                      },
                    ),

                  if (isLandScape)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        side: BorderSide(color: Theme.of(context).primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: isLandScape ? 15 : 8,
                          horizontal: isLandScape ? 20 : 10,
                        ),
                      ),
                      onPressed: () {
                        final targetedItem = foodFavorites[index];
                        int targetedIndex = food.indexOf(targetedItem);
                        setState(() {
                          food[targetedIndex] = food[targetedIndex].copyWith(
                            isFavorite: false,
                          );
                          foodFavorites.remove(targetedItem);
                        });
                      },
                      icon: Icon(
                        Icons.favorite,
                        color: Theme.of(context).primaryColor,
                        size: isLandScape
                            ? size.height * 0.1
                            : size.height * 0.035,
                      ),
                      label: Text(
                        'Remove',
                        style: TextStyle(
                          fontSize: isLandScape ? 22 : 16,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
