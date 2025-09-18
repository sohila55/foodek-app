import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';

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
    debugPrint('build Favorite Page Called !');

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

        itemBuilder: (context, index) => Card(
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
                  height: isLandScape ? size.height * 0.25 : size.height * 0.1,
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
                  IconButton(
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
                      size: size.height * 0.035,
                    ),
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
    );
  }
}
