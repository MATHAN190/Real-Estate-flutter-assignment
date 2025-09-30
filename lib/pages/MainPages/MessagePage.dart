import 'package:flutter/material.dart';
import 'package:real_estate_app/services/Paid.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
     final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor:Colors.grey.shade200 ,
        title: const Text('Messages', style: TextStyle(color: Colors.black  , fontWeight: FontWeight.bold)),),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset("assets/png/chat.png", height: 300),
             SizedBox(height: 20),
            Text("Chat Available Only in Premium Version", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold , color: Colors.red),),
            const SizedBox(height: 10),
             Center(
                                    child: Container(
                                      margin: EdgeInsets.only(top: 10),
                                      width: size.width * 0.5,
                                      height: size.height * 0.05,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.amber,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const Paid(),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          'Go Premium',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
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
