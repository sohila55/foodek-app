// Dart
// packages
// flutter
import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/category_item.dart';
// internal
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/pages/food_item_details.dart';
import 'package:food_delivery_app/ui_models/food_details_args.dart';
import 'package:food_delivery_app/widgets/food_item_widget.dart';

/////// the main page in the application that contain items //////////////////
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedCategoryId;
  bool enableCategoryFilter = false;
  late List<FoodItem> filteredFood;

  @override
  void initState() {
    super.initState();
    filteredFood = food;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    //
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    //// textScaler is a class from MediaQuery is used to reflect the size of the text in each platform system
    final textScale = MediaQuery.of(context).textScaler;
    //style: TextStyle(fontSize: textScale.scale(22)),

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ////////// clipRRect widget => Creates a rounded-rectangular clip as like container with border radius .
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

            ///////  category part ///////////////
            ///
            SizedBox(
              height: size.height * 0.1,
              width: size.width,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsDirectional.only(end: 16.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          if (selectedCategoryId == categories[index].id ||
                              !enableCategoryFilter) {
                            enableCategoryFilter = !enableCategoryFilter;
                          }
                          if (enableCategoryFilter) {
                            /////////// filter the food items based on the selected category

                            selectedCategoryId = categories[index].id;

                            ////// why we don't mek it as =>
                            ///filteredFood = filteredFood.where((item) => selectedCategoryId == item.id).toList();
                            ///becouse this solution make me in the socend filtering ,
                            ///we filter the previous filtered not the main list that contain all items .

                            filteredFood = food
                                .where(
                                  (item) =>
                                      selectedCategoryId == item.categoryId,
                                )
                                .toList();

                            debugPrint('Tapped on ${categories[index].name}');
                          } else {
                            selectedCategoryId = null;
                            filteredFood = food;
                          }
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedCategoryId == categories[index].id
                              ? Theme.of(context).primaryColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              categories[index].imagePath,
                              height: size.height * 0.05,
                              width: size.width * 0.2,
                            ),

                            Text(
                              categories[index].name,
                              style: TextStyle(
                                color:
                                    selectedCategoryId == categories[index].id
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: textScale.scale(12),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                itemCount: categories.length,
                shrinkWrap: true,
              ),
            ),

            SizedBox(height: size.height * 0.04),

            /////////// if (Platform.isAndroid) const Text('Classic Burger'),
            ///
            ///
            ///GridView.builder is a scrollable grid layout that builds its children lazily —
            /////// meaning, Flutter only creates the items that are visible on the screen, not all items at once.
            /////// This makes it efficient, especially for large lists or image galleries.
            /// Creates a scrollable 2D array of widgets that are created on demand.
            GridView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              //               SliverGridDelegateWithFixedCrossAxisCount =>	Fixed number of columns	3 columns always
              //                SliverGridDelegateWithMaxCrossAxisExtent	=> Tiles adapt to screen width	max 200px per tile
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isLandScape ? 4 : 2,
                mainAxisSpacing: size.height * 0.02,
                crossAxisSpacing: size.width * 0.02,
              ),
              itemCount: filteredFood.length,
              itemBuilder: (context, index) {
                return FoodItemWidget(
                  foodIndex: index,
                  onTap: () {
                    //////////////////////////////////////////////////////
                    ///to passing the correct index for eelemnet in the argument for the new page
                    ///we listing on the filtered food not the main list of elements that is food list
                    ///so we search on the index of elenment in the filtered food inside the food list
                    ///and store it in the targetedIndex variable
                    ///////////////////////////////////////////////////////
                    /// problem 2
                    //////////////////////////////////////////////////////////
                    /// isfavorite in the index inside filteredfood is false ,
                    ///  but i make true ,
                    /// so it doesn't existed , so it give the index equal -1 as there is no index with value
                    ///////////////////////////////////////////////////////////////////////////////////////////
                    ///
                    /// solution
                    ////////////////////////////////////////////////////////////////////////////
                    ///
                    ///
                    final targetedFoodItem = food.firstWhere(
                      (item) => item.id == filteredFood[index].id,
                    );
                    final targetedIndex = food.indexOf(targetedFoodItem);
                    Navigator.of(context)
                        .pushNamed(
                          FoodItemDetails.routeName,
                          // here we are passing the index of the food item to the details page
                          arguments: FoodDetailsArgs(foodIndex: targetedIndex),
                        )
                        /// the then method is used to handle the returned value from the pushNamed method after popping metthod
                        .then((value) {
                          setState(() {
                            /////// here we equaled filteredFood = food to make any changes in the filtered food from inside is deleted and return all items in th home page
                            ///
                            filteredFood = food;
                            /////// we make this variable equal null to return the color of the category is the base color .
                            ///
                            selectedCategoryId = null;
                          });
                          debugPrint('Returned value is $value');
                        });
                  },
                  filteredfood: filteredFood,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}




///////////////////////////////////////////////////////////////////
///                    indeces of the food items problem        ///
///  1- الاندكس اللى مستخدمينه فى الجريد ويدجت بتاع الفيلتريد فوود مش بتاع الفوود نفسه
/// 1-  we use the index of filtered food in the food widget item instead of the food index 
///
///
///
///
///
///
///


