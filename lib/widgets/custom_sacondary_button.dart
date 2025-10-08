import 'package:flutter/material.dart';

/// ignore: camel_case_types
/// custom button that is used in the app like (back button - favorite button)
class CustomSecondaryButton extends StatelessWidget {
  const CustomSecondaryButton({
    super.key,
    required this.height,
    required this.width,
    required this.icon,
    required this.onTap,
  });
  final double height;
  final double width;
  final Widget icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    /// GestureDetector as like InkWell but without hovering effect
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: icon,
      ),
    );
  }
}
