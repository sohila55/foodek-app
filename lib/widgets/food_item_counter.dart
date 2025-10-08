import 'package:flutter/material.dart';

// ignore: camel_case_types
// the class contain the counter of the food item in the food details page
class FoodItemCounter extends StatefulWidget {
  const FoodItemCounter({super.key});
  @override
  State<FoodItemCounter> createState() => _FoodItemCounterState();
}

class _FoodItemCounterState extends State<FoodItemCounter> {
  int counter = 1;

  //// increment and decrement functions to increase or decrease the counter value
  void increment() {
    setState(() {
      counter++;
    });
  }

  void decrement() {
    if (counter > 1) {
      setState(() {
        counter--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Row(
        children: [
          InkWell(
            onTap: decrement,

            child: Icon(
              Icons.minimize,
              color: counter > 1 ? Theme.of(context).primaryColor : Colors.grey,
              size: 25,
            ),
          ),
          SizedBox(width: 20.0),
          InkWell(
            onTap: () {},
            child: Text(
              counter.toString(),
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 20.0),

          InkWell(
            onTap: increment,

            child: Icon(
              Icons.add,
              color: Theme.of(context).primaryColor,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }
}
