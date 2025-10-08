import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/ui_models/food_details_args.dart';
import 'package:food_delivery_app/widgets/food_item_counter.dart';
import 'package:food_delivery_app/widgets/property_item.dart';
import 'package:food_delivery_app/widgets/secondary_buttons/back_button.dart';
import 'package:food_delivery_app/widgets/secondary_buttons/favorite_button.dart';

/// The details page of each food item has a details page////////////////////////
class FoodItemDetails extends StatelessWidget {
  const FoodItemDetails({super.key});

  ///// route name for this page
  static const String routeName = '/food-details';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    /// getting the food item details from the arguments passed from the home page ////////////
    final FoodDetailsArgs foodDetailsArgs =
        ModalRoute.of(context)!.settings.arguments as FoodDetailsArgs;

    final int foodIndex = foodDetailsArgs.foodIndex;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              ////// CustomScrollView is used to scroll the content of the page and used with slivers ////////////
              child: CustomScrollView(
                ///// Slivers are the building blocks of scrollable areas in Flutter.
                /// They are special widgets that can be combined to create complex scrolling effects and layouts.
                slivers: [
                  SliverAppBar(
                    leading: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Back_Button(
                        ontap: () {
                          /// void pop<T extends Object?>([T? result])  => T is meaning the datatype is a generic

                          Navigator.of(
                            context,

                            /// passing the name of this index to the previous page after popping method
                          ).pop<String>(food[foodIndex].name);
                        },
                        height: size.height * 0.06,
                        width: size.width * 0.11,
                      ),
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: FavoriteButton(
                          foodIndex: foodIndex,
                          height: size.height * 0.06,
                          width: size.width * 0.12,
                        ),
                      ),
                    ],
                    expandedHeight: size.height * 0.4,
                    backgroundColor: Colors.grey.shade300,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            food[foodIndex].imageUrl,
                            fit: BoxFit.contain,
                            height: size.height * 0.30,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      right: 16.0,
                      bottom: 46.0,
                      top: 16.0,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  food[foodIndex].name,
                                  style: Theme.of(context).textTheme.titleLarge!
                                      .copyWith(fontWeight: FontWeight.w600),
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  'Buffulo Burger',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(color: Colors.grey),
                                ),
                              ],
                            ),

                            FoodItemCounter(),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// IntrinsicHeight is a widget that sizes itself to the intrinsic height of its child.
                        /// This means that the IntrinsicHeight widget will expand or contract to fit the height of its child,
                        /// /// regardless of the height constraints imposed by its parent.
                        /// IntrinsicHeight = makes all children equal height
                        // (based on the tallest child) — perfect for creating balanced, aligned layouts,
                        // but use carefully due to performance cost.
                        IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Property_Item(
                                propertyName: 'Size',
                                propertyValue: 'Medium',
                              ),
                              VerticalDivider(endIndent: 0, indent: 0),
                              Property_Item(
                                propertyName: 'Size',
                                propertyValue: 'Medium',
                              ),

                              VerticalDivider(indent: 0, endIndent: 0),

                              Property_Item(
                                propertyName: 'Size',
                                propertyValue: 'Medium',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et .Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et .Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quis pharetra adipiscing ultrices vulputate posuere tristique. In sed odio nec aliquet eu proin mauris et .',

                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(color: Colors.grey, height: 1.5),
                        ),

                        SizedBox(height: size.height * 0.02),
                      ]),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 16.0,
              ),
              child: Row(
                children: [
                  Text(
                    'price : \$ ${food[foodIndex].price.toStringAsFixed(1)}',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(width: 30),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.01,
                          vertical: size.height * 0.015,
                        ),
                      ),
                      child: Text(
                        'Checkout',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}








/////////////////////////////////// slivers //////////////////////////////////
///
///Why Are They Called “Slivers”?

// Because they represent a slice of the scrollable view.
// When you scroll, Flutter “renders” only the visible slivers, making scrolling smooth and efficient.
// the Core Widget: CustomScrollView

// CustomScrollView is like a container that holds multiple slivers.

// Each sliver defines how a specific part of the scrollable area behaves.

// CustomScrollView(
//   slivers: [
//     SliverAppBar(...),      // A collapsing app bar
//     SliverList(...),        // A scrollable list
//     SliverGrid(...),        // A scrollable grid
//   ],
// )
//  Here, all parts scroll together smoothly in one scroll view.

