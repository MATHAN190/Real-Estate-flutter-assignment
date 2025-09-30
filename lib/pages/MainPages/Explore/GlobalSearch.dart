import 'package:flutter/material.dart';
import 'package:real_estate_app/SoftUi/SoftUICard.dart';
import 'package:real_estate_app/models/data_models.dart';
import 'package:real_estate_app/pages/MainPages/Explore/PropertyDetails.dart'; 
import 'package:real_estate_app/pages/MainPages/Explore/ServiceDetailPage.dart';


class GlobalSearchPage extends SearchDelegate<String> {
 
  final List<Map<String, dynamic>> allSearchItems;

 
  GlobalSearchPage({required this.allSearchItems});



  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; 
          showSuggestions(context);
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_arrow,
        progress: transitionAnimation,
      ),
      onPressed: () {
        close(context, 'Closed'); 
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) => buildSearchList(context);

  @override
  Widget buildSuggestions(BuildContext context) => buildSearchList(context);

  // List Builder
  Widget buildSearchList(BuildContext context) {
    final searchLower = query.toLowerCase();
    
    // Filter the data
    final filteredResults = allSearchItems.where((item) {
      final name = item['name']?.toLowerCase() ?? '';
      final role = item['role']?.toLowerCase() ?? '';
      final provider = item['provider']?.toLowerCase() ?? '';

      return name.contains(searchLower) || 
             role.contains(searchLower) || 
             provider.contains(searchLower);
    }).toList();

    return ListView.builder(
      itemCount: filteredResults.length,
      itemBuilder: (context, index) {
        final item = filteredResults[index];
        final type = item['type'];
        
        return SoftUICard(
          child: ListTile(
            leading: Icon(
              type == 'property' ? Icons.home : 
              type == 'professional' ? Icons.people : Icons.design_services,
            ),
            title: Text(item['name'] ?? item['propertyName'] ?? 'No Title'),
            subtitle: Text(type == 'property' ? item['location'] : item['role'] ?? item['provider'] ?? 'Service'),
            onTap: () {
              // Close the search 
              close(context, item['id']); 
              _navigateToDetailPage(context, item);
            },
          ),
        );
      },
    );
  }

  
  void _navigateToDetailPage(BuildContext context, Map<String, dynamic> item) {
   
    if (item['type'] == 'property') {
      final property = Property.fromMap(item, item['id']);
      Navigator.push(context, MaterialPageRoute(builder: (c) => Details(property: property)));
    } else if (item['type'] == 'service') {
      final service = Service.fromMap(item, item['id']);
      Navigator.push(context, MaterialPageRoute(builder: (c) => ServiceDetailPage(service: service)));
    } 
    
  }
}