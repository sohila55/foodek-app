import 'package:flutter/material.dart';
import 'package:food_delivery_app/widgets/custom_sacondary_button.dart';

//// back button in any page //////////
///
class Back_Button extends StatelessWidget {
  const Back_Button({
    super.key,
    required this.height,
    required this.width,
    required this.ontap,
  });
  final double height;
  final double width;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return CustomSecondaryButton(
      height: height,
      width: width,
      icon: Icon(
        Icons.chevron_left_sharp,
        size: height * 0.6,
        color: Theme.of(context).primaryColor,
      ),
      onTap: ontap,
    );
  }
}
