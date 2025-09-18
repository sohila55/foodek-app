class FavItems {
  final String name;
  final String imageUrl;
  final double price;

  FavItems({required this.name, required this.imageUrl, required this.price});
}

List<FavItems> favorite = [
  FavItems(
    name: 'Pizza',
    imageUrl: 'assets/images/categories/pizza.png',
    price: 9.99,
  ),
  FavItems(
    name: 'Burger',
    imageUrl: 'assets/images/categories/burger.png',
    price: 5.99,
  ),
  FavItems(
    name: 'Pasta',
    imageUrl: 'assets/images/categories/pasta.png',
    price: 7.99,
  ),
];
