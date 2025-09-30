import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;
  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.search, 'Explore'),
          _buildNavItem(1, Icons.favorite_border, 'Wishlists'),
          _buildNavItem(2, Icons.travel_explore, 'Trips'),
          _buildNavItem(3, Icons.message, 'Messages'),
          _buildNavItem(4, Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = index == selectedIndex;
    return Container(
      width: 70,
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 3),
         decoration: BoxDecoration(
        color: Colors.grey[200],
        boxShadow: isSelected?[
          BoxShadow(
            color: Colors.white.withOpacity(0.7),
            offset: Offset(-3, -3),
            blurRadius: 3,
            spreadRadius: 0.1,
          ),
          BoxShadow(
            color: Colors.grey.shade500.withOpacity(0.7),
            offset: Offset(3, 3),
            blurRadius: 3,
            spreadRadius: 0.1,
          ),
          //other wise
        ]:[],
        
        borderRadius:isSelected? BorderRadius.circular(30) : BorderRadius.zero
      ),

      child: GestureDetector(
        onTap: ()=>onItemTapped(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: isSelected? 26 : 20,
                color: isSelected? Colors.pinkAccent : Colors.grey[700],
                
              ),
              Text(
                label,
                style: TextStyle(
                  color: isSelected?Colors.pinkAccent  : Colors.grey[700],
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
