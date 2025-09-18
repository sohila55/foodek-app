import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/account_page.dart';
import 'package:food_delivery_app/pages/favorite_page.dart';
import 'package:food_delivery_app/pages/home_page.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int selectedIndex = 0;
  // List of pages to navigate to
  // You can replace these with your actual pages
  List<Widget> pages = const [HomePage(), FavouritePage(), AccountPage()];
  @override
  Widget build(BuildContext context) {
    void onTappedIndex(int newIndex) {
      // Handle the index change here
      // For example, you can use a setState to update the selected index
      setState(() {
        selectedIndex = newIndex;
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Foodak',
          style: TextStyle(
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[100],
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.grey[200],
      drawer: const Drawer(),

      body: pages[selectedIndex], // Display the selected page

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
        currentIndex: selectedIndex,
        selectedItemColor: Theme.of(
          context,
        ).primaryColor, // Default color if blue is not available
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: onTappedIndex,
      ),
    );
  }
}
