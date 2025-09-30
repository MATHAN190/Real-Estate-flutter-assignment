import 'package:flutter/material.dart';
import 'package:real_estate_app/models/data_models.dart';
import 'package:real_estate_app/pages/MainPages/Explore/ExplorePage.dart';
import 'package:real_estate_app/services/firestoreService.dart';
import 'package:real_estate_app/services/TwoCol.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: const Text(
          'Wishlists',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.grey.shade200,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade200,
      body: StreamBuilder<List<Property>>(
        stream: FirestoreService().getWishlistedProperties(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Image.asset('assets/gif/loader.gif'));
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Error loading wishlists: ${snapshot.error}'),
            );
          }

          final wishListedProperties = snapshot.data;

           if (wishListedProperties == null || wishListedProperties.isEmpty) {
            // Display if the wishlist is empty
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      'You have no favorite items yet!',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Tap the heart icon on any property to add it here.',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
           }
            // Display the wishlisted 
          return TwoColumnGrid(
            itemCount: wishListedProperties.length,
            itemBuilder: (context, index) {
              final property = wishListedProperties[index];
              
              return PropertyCard(property: property);
            },
          );
          
        },
      ),
    );
  }
}
