import 'package:flutter/material.dart';
import 'package:real_estate_app/models/data_models.dart';
import 'package:real_estate_app/pages/MainPages/Explore/Reserved.dart';
import 'package:real_estate_app/pages/MainPages/MessagePage.dart';
import 'package:real_estate_app/services/firestoreService.dart';
import 'package:real_estate_app/SoftUi/SoftUICard.dart'; 


class Details extends StatefulWidget {
  final Property property;
  const Details({super.key, required this.property});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {

  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    
    _isFavorite = widget.property.isWishlisted;
  }

  
  void _toggleFavorite() async {
    
    setState(() {
      _isFavorite = !_isFavorite;
    });

   
    await FirestoreService().toggleWishlistStatus(
      widget.property,
      widget.property.isWishlisted,
    );

    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? 'Added ${widget.property.name} to Wishlist!'
              : 'Removed ${widget.property.name} from Wishlist!',
        ),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
        
          SliverAppBar(
            expandedHeight: 350.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 10, bottom: 15, right: 60),
              title: Text(
                widget.property.name,
                style: TextStyle(color: Colors.white),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(widget.property.imageUrl, fit: BoxFit.cover),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Actions on the AppBar
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.black,
                    size: 28,
                  ),
                  onPressed: _toggleFavorite,
                ),
              ),
            ],
          ),

          float(),
          // 2. Main Content
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '£${widget.property.price}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.property.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Location and Rating
                    locationAndRate(),
                    const Divider(height: 30),
                    // Ratings Section
                    SizedBox(height: 10),
                    ratings(),
                    //Normal Details
                    Divider(),
                    include(),
                    Divider(),
                    // Description Card (Soft UI)
                    description(),
                    const SizedBox(height: 30),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 10,
                      ),
                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              "What this place offers",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),

                          Row(
                            children: [
                              Icon(Icons.image),
                              SizedBox(width: 20),
                              Text(
                                "Beautifull view",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.kitchen),
                              SizedBox(width: 20),
                              Text(
                                "Kitchen",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.wifi),
                              SizedBox(width: 20),
                              Text(
                                "Free wifi",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.table_restaurant),
                              SizedBox(width: 20),
                              Text(
                                "Dedicated workspace ",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.car_rental),
                              SizedBox(width: 20),
                              Text(
                                "Free parking ",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.alarm),
                              SizedBox(width: 20),
                              Text(
                                "Smoke Alarm",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Contact bot
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const MessagesPage(),
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Contacting Agent...'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: Colors
                              .blueGrey
                              .shade100, 
                          foregroundColor: Colors.blueGrey.shade800,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 5,
                        ),
                        child: const Text(
                          'Chat with Agent',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  SoftUICard description() {
    return SoftUICard(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Property Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            'This highly-rated property in the UK is available for rent through Vonto Real Estate. It features stunning amenities and a prime location in ${widget.property.location}. Contact our certified Estate Agents for a viewing or legal counsel.',
            style: TextStyle(color: Colors.grey.shade700, height: 1.5),
          ),
        ],
      ),
    );
  }

  Row locationAndRate() {
    return Row(
      children: [
        Icon(Icons.location_on, size: 20, color: Colors.grey.shade600),
        Text(
          widget.property.location,
          style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
        ),
        const Spacer(),
      ],
    );
  }

  Center include() {
    return Center(
      child: Container(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 7),
              child: Row(
                children: [
                  Icon(Icons.air, color: Colors.blueGrey.shade600),
                  SizedBox(width: 20),
                  Text(
                    "Designed for staying cool",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            //key
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 7),
              child: Row(
                children: [
                  Icon(Icons.key, color: Colors.blueGrey.shade600),
                  SizedBox(width: 20),
                  Text(
                    "Exceptional check-in experience",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            //View
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 7),
              child: Row(
                children: [
                  Icon(Icons.image, color: Colors.blueGrey.shade600),
                  SizedBox(width: 20),
                  Text(
                    "Beautyfull view",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverAppBar float() {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      pinned: true,
      toolbarHeight: 80,
      backgroundColor: Colors.white,
      expandedHeight: 100,
      flexibleSpace: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      '£${widget.property.price} +',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade800,
                      ),
                    ),
                    Text(
                      "Inclusive of all taxes",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 80),
              Container(
                margin: EdgeInsets.only(right: 20),
                padding: EdgeInsets.all(8),
                height: 60,
                width: 130,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 245, 34, 104),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              Reserved(property: widget.property),
                        ),
                      );
                    },
                    child: Text(
                      "Reserve",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Center ratings() {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            Positioned(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Image.asset('assets/png/rating.png', width: 1000),
              ),
            ),
            Positioned(
              top: 55,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  widget.property.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            Positioned(
              top: 150,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Guest favourite',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
