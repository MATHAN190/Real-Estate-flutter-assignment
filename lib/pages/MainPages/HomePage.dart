import 'package:flutter/material.dart';
import 'package:real_estate_app/pages/MainPages/Explore/ExplorePage.dart';
import 'package:real_estate_app/pages/MainPages/MessagePage.dart';
import 'package:real_estate_app/pages/MainPages/ProfilePage.dart';
import 'package:real_estate_app/pages/Trip.dart';
import 'package:real_estate_app/pages/MainPages/WishList.dart';
//soft
import '../../SoftUi/NaviBottom.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    ExplorePage(),
    WishlistPage(),
    MyTripsPage(),
    MessagesPage(),
    Profilepage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: SafeArea(
        child: CustomBottomNav(
          selectedIndex: _selectedIndex,
          onItemTapped: _onItemTapped,
          ),
      )
    );
  }
}
