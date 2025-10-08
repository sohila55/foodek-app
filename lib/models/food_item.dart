class FoodItem {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final bool isFavorite;
  final String categoryId;

  FoodItem({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.isFavorite = false,
  });

  FoodItem copyWith({
    String? name,
    String? imageUrl,
    double? price,
    bool? isFavorite,
    String? id,
    String? categoryId,
  }) {
    return FoodItem(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

List<FoodItem> food = [
  FoodItem(
    name: "Chiken Burger",
    imageUrl: "assets/images/categories/burger.png",
    price: 8.5,
    id: "burger 1",
    categoryId: "1",
  ),
  FoodItem(
    name: "Salamy Pizza",
    imageUrl: "assets/images/categories/pizza.png",
    price: 10.0,
    id: "pizza 1",
    categoryId: "2",
  ),
  FoodItem(
    name: "Pasta",
    imageUrl: "assets/images/categories/pasta.png",
    price: 7.5,
    id: "pasta 1",
    categoryId: "3",
  ),
  FoodItem(
    name: "Meat Burger",
    imageUrl: "assets/images/categories/burger.png",
    price: 5.0,
    id: "burger 2",
    categoryId: "1",
  ),
  FoodItem(
    name: "Cheese Burger",
    imageUrl: "assets/images/categories/burger.png",
    price: 12.0,
    id: "burger 3",
    categoryId: "1",
  ),
  FoodItem(
    name: "Lazania",
    imageUrl: "assets/images/categories/pasta.png",
    price: 15.0,
    id: "pasta 2",
    categoryId: "3",
  ),
  FoodItem(
    name: "Tuna Pizza",
    imageUrl: "assets/images/categories/pizza.png",
    price: 4.5,
    id: "pizza 2",
    categoryId: "2",
  ),
];
