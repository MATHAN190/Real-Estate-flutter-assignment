import 'package:flutter/material.dart';
import 'package:real_estate_app/pages/MainPages/HomePage.dart';
import 'package:real_estate_app/services/firestoreService.dart';
import 'package:real_estate_app/models/data_models.dart';

class Reserved extends StatefulWidget {
  final Property property;

  const Reserved({super.key, required this.property});

  @override
  State<Reserved> createState() => _ReservedState();
}

class _ReservedState extends State<Reserved> {
  int adults = 1;
  int children = 0;

  //total

  double get totalAmount =>
      widget.property.price * adults + (widget.property.price * children * 0.5);

  void _reserveTrip() async {
    await FirestoreService().addReserve(
      property: widget.property,
      adults: adults,
      children: children,
      totalAmount: totalAmount,
    );

    Navigator.of(context).push(
      MaterialPageRoute(builder: (context)=>const Homepage()),
      
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: CustomSnack(),
        backgroundColor: Colors.grey.shade200,
       
      ),
    );
  }

  Container CustomSnack() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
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
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(height: 10),
                  Text(
                    "Order Confirm Successfull",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.property.name}',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Price : £ ${widget.property.price.toStringAsFixed(2)} / night',
            ),
            const SizedBox(height: 20),

            //adults
            _buildCounter(
              ' Adults',
              adults,
              (newValue) => setState(() {
                adults = newValue;
              }),
            ),
            //childres
            _buildCounter(
              'Children',
              children,
              (newValue) => setState(() {
                children = newValue;
              }),
            ),
            const Divider(height: 40),

            //total
            Text(
              'Total Reservation Amount: £${totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: _reserveTrip,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    height: 60,
                    width: 130,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 245, 34, 104),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "Confirm Your Booking",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40,),
            Text("Please Check Your Trip plan on MyTrip "),
          ],
        ),
      ),
    );
  }
}

Widget _buildCounter(String label, int count, Function(int) onChanged) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 18)),
        Row(
          children: [
            IconButton(
              onPressed: count > 0 ? () => onChanged(count - 1) : null,
              icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
            ),
            Text(count.toString(), style: const TextStyle(fontSize: 18)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.green),
              onPressed: () => onChanged(count + 1),
            ),
          ],
        ),
      ],
    ),
  );
}
