import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Ui/Screens/HomePage.dart';
import 'package:flutter_app/Ui/Screens/cart.dart';
import 'package:flutter_app/Ui/Screens/categories.dart';
import 'package:flutter_app/Ui/Screens/explorer.dart';
import 'package:flutter_app/Ui/Screens/profile.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(MaterialApp(
//     home: Rootpage(),
//   ));
// }

class Rootpage extends StatelessWidget {
  Rootpage({super.key});

  List<Widget> pages = [
    Homepage(),
    Categories(),
    Explorer(),
    Cart(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: PageView(
          controller: Provider.of<AppProvider>(context).pageController,
          physics: NeverScrollableScrollPhysics(),
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
            onTap: (value) {
              Provider.of<AppProvider>(context, listen: false).PageCont(value);
              Provider.of<AppProvider>(context, listen: false).RootIndex(value);
            },
            currentIndex: Provider.of<AppProvider>(context).currentIndex,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.amber,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'.tr()),
              BottomNavigationBarItem(
                  icon: Icon(Icons.category), label: 'Categories'.tr()),
              BottomNavigationBarItem(
                  icon: Icon(Icons.explore), label: 'Explorer'.tr()),
              BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart), label: 'Cart'.tr()),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Profile'.tr()),
            ]));
  }
}
