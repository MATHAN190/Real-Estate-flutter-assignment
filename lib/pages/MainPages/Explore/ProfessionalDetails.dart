import 'package:flutter/material.dart';
import 'package:real_estate_app/models/data_models.dart';
import 'package:real_estate_app/pages/MainPages/MessagePage.dart';
import 'package:real_estate_app/SoftUi/SoftUICard.dart'; 


class Professionaldetails extends StatefulWidget {
  final Professional professional;
  const Professionaldetails({super.key, required this.professional});

  @override
  State<Professionaldetails> createState() => _DetailsState();
}

class _DetailsState extends State<Professionaldetails> {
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
                widget.professional.name,
                style: TextStyle(shadows: [Shadow(blurRadius: 5)],color: Colors.white),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(widget.professional.imageUrl, fit: BoxFit.cover),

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
                    Icons.verified,color: Colors.blue,size: 30,
                  ),
                  onPressed: (){},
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
                    Row(
                      children: [
                        Text(
                          widget.professional.name,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ), 
                        SizedBox(width: 10,),
                        Icon(Icons.verified , color: Colors.blueAccent,)
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.professional.role,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                  Divider(),
                    // Ratings Section
                    SizedBox(height: 10),
                    ratings(),
                   
                    // include(),
                    Divider(),
                    // Description Card (Soft UI)
                    description(),
                    const SizedBox(height: 30),

                    // whatoffer(),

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
            'Professional  Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            'Meet ${widget.professional.name}, a highly-rated ${widget.professional.role} with a ${widget.professional.rating} rating. They specialize in property and investment services across the UK and Europe. ${widget.professional.name} is a verified member of the SY-Group network, available for immediate consultation and collaboration. Contact them directly via the messaging feature for paid services.',
            style: TextStyle(color: Colors.grey.shade700, height: 1.5),
          ),
        ],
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
                      '${widget.professional.rating} +',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade800,
                      ),
                    ),
                    Text(
                      "Rating and Support",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 100),
              Container(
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
                      // Navigator.of(context).push(
                      //   MaterialPageRoute(
                      //     builder: (context) =>
                      //         Reserved(property: widget.professional),
                      //   ),
                      // );
                    },
                    child: Text(
                      "Contact",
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
                  widget.professional.rating.toStringAsFixed(1),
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
                  widget.professional.role,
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

