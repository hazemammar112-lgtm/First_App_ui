import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/Favourite_Screen.dart';
import 'package:frist_app_ui/screens/Home_page.dart';
import 'package:frist_app_ui/screens/My_cart.dart';
import 'package:frist_app_ui/screens/ProductDetailScreen.dart';
import 'package:frist_app_ui/screens/account_screen.dart';
import 'package:frist_app_ui/screens/exbloer.dart';
import 'package:frist_app_ui/screens/filltering.dart';
import 'package:frist_app_ui/screens/products_screen.dart';

class Bootomnavigatobar extends StatefulWidget {
  const Bootomnavigatobar({super.key});

  @override
  State<Bootomnavigatobar> createState() => _BootomnavigatobarState();
}

class _BootomnavigatobarState extends State<Bootomnavigatobar> {
  int currentIndex = 0;
  final List<Widget> screns = [
    HomePage(),
    MyCart(),
    AccountScreen(),
    FavouriteScreen(),
    ExploreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screns[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0XFF53B175),
        unselectedItemColor: Colors.black,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "explor"),
        ],
      ),
    );
  }
}
