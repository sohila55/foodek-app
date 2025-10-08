import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/custom_sacondary_button.dart';

///  favorite  button in any page  ////////////
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({
    super.key,
    required this.foodIndex,
    required this.height,
    required this.width,
  });
  final int foodIndex;
  final double height;
  final double width;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  @override
  Widget build(BuildContext context) {
    return CustomSecondaryButton(
      height: widget.height,
      width: widget.width,
      icon: Icon(
        //////////////// logic part for favorite ////////////////////////////////
        ///
        food[widget.foodIndex].isFavorite == true
            ? Icons.favorite
            : Icons.favorite_border_outlined,

        color: Theme.of(context).primaryColor,
        size: widget.height * 0.5,
      ),
      onTap: () {
        //////// to change the state of isFavorite from false to true when pressing the avorite button //////
        setState(() {
          food[widget.foodIndex] = food[widget.foodIndex].copyWith(
            isFavorite: true,
          );
        });
      },
    );
  }
}
