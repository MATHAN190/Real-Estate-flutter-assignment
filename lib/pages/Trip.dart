

import 'package:flutter/material.dart';
import 'package:real_estate_app/services/firestoreService.dart';

class MyTripsPage extends StatelessWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips & Reservations',style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: FirestoreService().getMyTrips(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Someting Went Wrong ${snapshot.error}'));
          }
          
          final trips = snapshot.data;

          if (trips == null || trips.isEmpty) {
            return const Center(
              child: Text('No active reservations found.', style: TextStyle(color: Colors.grey)),
            );
          }

          return ListView.builder(
            itemCount: trips.length,
            itemBuilder: (context, index) {
              final trip = trips[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  leading: trip['imageUrl'] != null ? Image.network(trip['imageUrl'], width: 50, fit: BoxFit.cover) : null,
                  title: Text(trip['propertyName'] ?? 'Unknown Property', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Adults: ${trip['adults']}, Children: ${trip['children']}\nLocation: ${trip['location']}'),
                  trailing: Text('£${(trip['totalAmount'] as num?)?.toStringAsFixed(2) ?? '0.00'}', style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}