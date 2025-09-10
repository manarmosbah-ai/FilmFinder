
import 'package:find_movie/screens/home_screen.dart';

import 'package:find_movie/screens/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_colors/colors.dart';
import '../provider_managment/Trending provider.dart';
import '../provider_managment/search_provider.dart';

class BaseScreen extends StatefulWidget {
  const BaseScreen({super.key});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

int Selected_index = 0;

class _BaseScreenState extends State<BaseScreen> {
  @override
  Widget build(BuildContext context) {
    Widget currentPage;

    switch (Selected_index) {
      case 0:
        currentPage = ChangeNotifierProvider<Trendprovider>(
          create: (context) => Trendprovider(),
          child: HomeScreen(),
        );
        break;
      case 1:
        currentPage = ChangeNotifierProvider(create: (context)=>SearchProvider(),
            child:SearchScreen());
        break;


      default:
        currentPage = HomeScreen();
    }

    return Scaffold(
      body: currentPage,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFF46B3C),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        backgroundColor: Appcolor.back_ground_color,
        iconSize: 40,
        elevation: 40,
        currentIndex: Selected_index,
        onTap: (value) {
          setState(() {
            Selected_index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),

        ],
      ),
    );
  }
}
