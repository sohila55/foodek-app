class FoodItem {
  final String name;
  final String imageUrl;
  final double price;
  final bool isFavorite;

  FoodItem({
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
  }) {
    return FoodItem(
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
  ),
  FoodItem(
    name: "Salamy Pizza",
    imageUrl: "assets/images/categories/pizza.png",
    price: 10.0,
  ),
  FoodItem(
    name: "Pasta",
    imageUrl: "assets/images/categories/pasta.png",
    price: 7.5,
  ),
  FoodItem(
    name: "Meat Burger",
    imageUrl: "assets/images/categories/burger.png",
    price: 5.0,
  ),
  FoodItem(
    name: "Cheese Burger",
    imageUrl: "assets/images/categories/burger.png",
    price: 12.0,
  ),
  FoodItem(
    name: "Lazania",
    imageUrl: "assets/images/categories/pasta.png",
    price: 15.0,
  ),
  FoodItem(
    name: "Tuna Pizza",
    imageUrl: "assets/images/categories/pizza.png",
    price: 4.5,
  ),
];
