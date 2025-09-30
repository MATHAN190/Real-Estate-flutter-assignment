import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:real_estate_app/SoftUi/SoftUICard.dart';
import 'package:real_estate_app/main.dart';
import 'package:real_estate_app/services/Paid.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    // Default values
    String displayName = 'Guest User';
    String displayEmail = "N/A";
    String profileImageUrl = "";
    String initial = "G";

    if (currentUser != null) {
      if (currentUser.isAnonymous) {
        // Logged in as Guest
        displayName = 'Guest User';
        displayEmail = 'N/A';
        initial = 'G';
      } else {
        //  Email or Google
        displayName =
            currentUser.displayName ??
            (currentUser.email ?? 'User').split('@').first;
        displayEmail = currentUser.email ?? 'Email Not Available';
        profileImageUrl = currentUser.photoURL ?? '';
        initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : '?';
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(backgroundColor: Colors.grey.shade50,title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold),),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //  Profile Card
              SoftUICard(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.blue.shade300,
                      backgroundImage: profileImageUrl.isNotEmpty
                          ? NetworkImage(profileImageUrl)
                          : null,
                      child: profileImageUrl.isEmpty
                          ? Text(
                              initial,
                              style: const TextStyle(
                                fontSize: 40,
                                color: Colors.white,
                              ),
                            )
                          : null,
                    ),

                    const SizedBox(height: 10),
                    Text(
                      displayName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      displayEmail,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> Paid()));
                    },
                    child: SoftUICard(
                      child: Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: 10,
                          vertical: 5,
                          
                        ),
                        child: Column(
                          children: [
                            Center(
                              child: Icon(Icons.electric_bolt, color: Colors.orange.shade300, size: 30),
                            ),
                            Text("Boost Your Profile", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
                          ],
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> Paid()));
                    },
                    child: SoftUICard(
                      child: Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: 10,
                          vertical: 5,
                          
                        ),
                        child: Column(
                          children: [
                            Center(
                              child: Icon(Icons.star, color: Colors.orange.shade300, size: 30),
                            ),
                            Text("Become a Host", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              _buildProfileOption(context, Icons.settings, 'Account Settings'),
              _buildProfileOption(context, Icons.help_outline, 'Get Help'),
              _buildProfileOption(context, Icons.security, 'Privacy'),
              _buildProfileOption(context, Icons.gavel, 'Legal'),

              const SizedBox(height: 20),

              // Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    FirebaseAuth.instance.signOut();
                    GoogleSignIn().signOut(); 
                    Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => const AuthCheck()), 
    (Route<dynamic> route) => false, // Clears the Stack
);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.redAccent.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Log Out',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SoftUICard(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade700),
            const SizedBox(width: 15),
            Text(title, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
