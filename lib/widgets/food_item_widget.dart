import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';

class FoodItemWidget extends StatefulWidget {
  final int foodIndex;

  FoodItemWidget({super.key, required this.foodIndex}) {
    debugPrint('Constructor FoodItemWidget Called !');
  }

  @override
  State<FoodItemWidget> createState() {
    debugPrint('Create State FoodItemWidget Called !');
    return _FoodItemWidgetState();
  }
}

class _FoodItemWidgetState extends State<FoodItemWidget>
    with WidgetsBindingObserver {
  _FoodItemWidgetState() {
    debugPrint('Constructor _FavouritePageState Favorite Page Called !');
  }
  @override
  initState() {
    super.initState();

    debugPrint('initState Favorite Page Called !');

    /// tell the memory that listening for the state of app cycle
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  didChangeDependencies() {
    debugPrint('didChangeDependencies Favorite Page Called !');
    super.didChangeDependencies();
  }

  @override
  dispose() {
    debugPrint('dispose Favorite Page Called !');

    /// remove the observer to prevent memory leaks
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /////////////////////////////////////builtin method to knowthe state of app cycle
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('Current State = $state');
  }

  @override
  void didUpdateWidget(covariant FoodItemWidget oldWidget) {
    debugPrint('didUpdateWidget Favorite Page Called !');
    super.didUpdateWidget(oldWidget);
  }

  bool isFav = false;
  @override
  Widget build(BuildContext context) {
    final hieght = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: constraints.maxHeight * 0.01),

            Stack(
              alignment: Alignment.topCenter,

              children: [
                Image.asset(
                  food[widget.foodIndex].imageUrl,
                  height: constraints.maxHeight * 0.4,
                  fit: BoxFit.cover,
                ),

                Align(
                  alignment: Alignment.topRight,

                  child: Container(
                    height: constraints.maxHeight * 0.2,
                    width: constraints.maxWidth * 0.3,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          food[widget.foodIndex] = food[widget.foodIndex]
                              .copyWith(isFavorite: true);
                        });
                      },
                      icon: Icon(
                        //////////////// logic part for favorite ////////////////////////////////
                        food[widget.foodIndex].isFavorite == true
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                      ),
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: constraints.maxHeight * 0.05),
            SizedBox(
              height: constraints.maxHeight * 0.15,
              child: FittedBox(
                child: Text(
                  food[widget.foodIndex].name,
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

              child: FittedBox(
                child: Text(
                  '\$ ${food[widget.foodIndex].price.toStringAsFixed(1)}',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
