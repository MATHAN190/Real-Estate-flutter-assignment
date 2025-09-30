

import 'package:flutter/material.dart';
import 'package:real_estate_app/models/data_models.dart';
import 'package:real_estate_app/pages/MainPages/Explore/ProfessionalDetails.dart';
import 'package:real_estate_app/pages/MainPages/Explore/PropertyDetails.dart';
import 'package:real_estate_app/pages/MainPages/Explore/ServiceDetailPage.dart';
import 'package:real_estate_app/services/firestoreService.dart';
import 'package:real_estate_app/SoftUi/SoftUiCard.dart';
import 'package:real_estate_app/services/TwoCol.dart';
import 'package:cached_network_image/cached_network_image.dart'; 
import 'GlobalSearch.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar: AppBar(
          backgroundColor: Colors.grey.shade50,
          title:  SizedBox(
           
            child: Row(
              children: [
                Image.asset('assets/png/vlogo.png',width: 30,height: 30,),
                
                Text('Vonto',style: TextStyle(fontWeight: FontWeight.bold),)
              ],
            ),
          ),
          actions: [
             Container(
              margin: EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color:Colors.white ,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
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
                ]
              ),
               child: IconButton(
                           icon: const Icon(Icons.search,color: Colors.pinkAccent,),
               onPressed: () async {
                    // 1. Fetch ALL data first
                    final allData = await FirestoreService().fetchallSearchData(); 
                    
                    // 2. Open the search 
                    showSearch(
                      context: context,
                      delegate: GlobalSearchPage(allSearchItems: allData), // Pass the data!
                    );
                },
                ),
             ),
          ],
          bottom: TabBar(
          indicatorColor: Colors.pinkAccent,
          labelColor: Colors.pinkAccent,
          unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Image.asset("assets/png/home.png", height: 30, width: 30), text: 'Home'),
              Tab(icon: Image.asset("assets/png/prof.png", height: 30, width: 30), text: 'Professionals'),
              Tab(icon: Image.asset("assets/png/service.png", height: 30, width: 30), text: 'Services'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPropertyList(),
            _buildProfessionalList(),
            _buildServiceList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyList() {
    return StreamBuilder<List<Property>>(
      stream: FirestoreService().getProperties(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No Properties Found.'));
        }

        final properties = snapshot.data!;
    
    
        return TwoColumnGrid(
          itemCount: properties.length,
          itemBuilder: (context, index) {
            final property = properties[index];
            return PropertyCard(property: property);
          },
        );
      },
    );
  }

  

  Widget _buildProfessionalList() {
    return StreamBuilder<List<Professional>>(
      stream: FirestoreService().getProfessionals(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No Professionals Found.'));
        }

        final professionals = snapshot.data!;
        return TwoColumnGrid(
          itemCount: professionals.length,
          itemBuilder: (context, index) {
            final professional = professionals[index];
            return ProfessionalCard(professional: professional);
          },
        );
      },
    );
  }

  Widget _buildServiceList() {
    return StreamBuilder<List<Service>>(
      stream: FirestoreService().getServices(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No Services Found.'));
        }

        final services = snapshot.data!;
        return TwoColumnGrid(
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return ServiceCard(service: service);
          },
        );
      },
    );
  }
}



class PropertyCard extends StatelessWidget {
  final Property property;
  const PropertyCard({required this.property});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => Details(property: property),
          ),
        );
      },
      child: SoftUICard(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: SizedBox( 
                height: 100,
                width: double.infinity,
                child: CachedNetworkImage(
                  imageUrl: property.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>  Center(child: Image.asset('assets/gif/loader.gif')), // Loading placeholder
                  errorWidget: (context, url, error) => Image.asset('assets/img/property_place.jpg', fit: BoxFit.cover), // Error placeholder
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(property.name, style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20), maxLines: 2, overflow: TextOverflow.ellipsis),
                  Text(property.location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('£${property.price}', style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.green, size: 16),
                      Text('${property.rating}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfessionalCard extends StatelessWidget {
  final Professional professional;
  const ProfessionalCard({required this.professional});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => Professionaldetails(professional:professional),
          ),
        );
      },
      child: SoftUICard(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            ClipOval(
              child: SizedBox(
                height: 120,
                width: 120,
                child: CachedNetworkImage(
                  imageUrl: professional.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>  Center(child: Image.asset('assets/gif/loader.gif')),
                  errorWidget: (context, url, error) => Image.asset('assets/img/prof_place.jpg', fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              professional.name,
              style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(professional.role, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star, color: Colors.green, size: 16),
                Center(child: Text('${professional.rating}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold,fontSize: 16))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final Service service;
  const ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
         Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceDetailPage(service: service), 
          ),
        );
      },
      child: SoftUICard(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 120,
                width: double.infinity,
                child: CachedNetworkImage(
                  imageUrl: service.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>  Center(child: Image.asset('assets/gif/loader.gif')),
                  errorWidget: (context, url, error) => Image.asset('assets/img/ser.jpg', fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              service.name,
              style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
            Text('£${service.price}/hr', style: const TextStyle(fontSize: 14, color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}