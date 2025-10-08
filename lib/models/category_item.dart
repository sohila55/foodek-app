import 'package:food_delivery_app/utilities/app_assets.dart';

class CategoryItem {
  final String id;
  final String name;
  final String imagePath;

  CategoryItem({required this.id, required this.name, required this.imagePath});
}

List<CategoryItem> categories = [
  CategoryItem(id: '1', name: 'Burger', imagePath: AppAssets.burger),
  CategoryItem(id: '2', name: 'Pizza', imagePath: AppAssets.pizza),
  CategoryItem(id: '3', name: 'Pasta', imagePath: AppAssets.pasta),
  CategoryItem(id: '4', name: 'fries', imagePath: AppAssets.fries),
  CategoryItem(id: '5', name: 'souces', imagePath: AppAssets.souces),
  CategoryItem(id: '6', name: 'drinks', imagePath: AppAssets.drinks),
  CategoryItem(
    id: '7',
    name: 'souri_sandwich',
    imagePath: AppAssets.souri_sandwich,
  ),
  CategoryItem(id: '8', name: 'salad', imagePath: AppAssets.salad),
];
