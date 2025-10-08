import 'package:flutter/material.dart';

// ignore: camel_case_types

// class contain details about the property of the food item like (calories - time - size)
class Property_Item extends StatelessWidget {
  const Property_Item({
    super.key,
    required this.propertyName,
    required this.propertyValue,
  });

  final propertyName;

  final propertyValue;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // the property name as like size or time or calories
        Text(
          propertyName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),

        // the property value like small or 25 calories or 25 minutes
        Text(
          propertyValue,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
