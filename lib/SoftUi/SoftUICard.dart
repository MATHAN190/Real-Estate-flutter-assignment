import 'package:flutter/material.dart';

class SoftUICard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;

  const SoftUICard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(8.0),
  });

  @override
  Widget build(BuildContext context) {
   
     Color baseColor = Colors.grey.shade200;
    
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: baseColor, 
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
        
           BoxShadow(
            color: Colors.white.withOpacity(0.7),
            offset: Offset(-3, -3),
            blurRadius: 3,
            spreadRadius: 0.5,
          ),
           
         
          BoxShadow(
            color: Colors.grey.shade500.withOpacity(0.7),
            offset: const Offset(4, 3),
            blurRadius: 3,
            spreadRadius: 0.5,
          ),
        ],
      ),
      child: child,
    );
  }
}