import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:healtyca_app/carebot_screen.dart'; // To navigate to assistant
import 'package:healtyca_app/edit_profile_screen.dart';
import 'package:healtyca_app/login_screen.dart'; // For logout

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return StreamBuilder<DocumentSnapshot>(
      stream: user != null
          ? FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots()
          : null,
      builder: (context, snapshot) {
        String userName = 'User';
        String userEmail = user?.email ?? 'No Email';
        
        if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          userName = data['name'] ?? 'User';
          // Email usually from Auth, but if stored in Firestore we can use that too
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'Profile',
              style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo
                  Image.asset(
                    'assets/logo-health.png',
                    height: 80,
                  ),
                  const SizedBox(height: 20),
                  
                  // Profile Image
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: (snapshot.data!.data() as Map<String, dynamic>)['photo_url'] != null && (snapshot.data!.data() as Map<String, dynamic>)['photo_url'] != ""
                        ? NetworkImage((snapshot.data!.data() as Map<String, dynamic>)['photo_url']) 
                        : null,
                    child: (snapshot.data!.data() as Map<String, dynamic>)['photo_url'] == null || (snapshot.data!.data() as Map<String, dynamic>)['photo_url'] == ""
                        ? const Icon(Icons.person, size: 60, color: Colors.grey)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  
                  // User Name
                  Text(
                    userName,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    userEmail,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Menu Options
                  _buildProfileOption(context, Icons.person_outline, 'My Health Data', onTap: () {
                     // Can simply show a dialog or snackbar for now or navigate to EditProfile
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Use Edit Profile to see details')));
                  }),
                  _buildProfileOption(context, Icons.edit_outlined, 'Edit Profile', onTap: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (context) => const EditProfileScreen())
                    );
                  }),
                  _buildProfileOption(context, Icons.settings_outlined, 'Settings'),
                  _buildProfileOption(context, Icons.notifications_outlined, 'Notifications'),
                  _buildProfileOption(context, Icons.privacy_tip_outlined, 'Privacy Policy'),
                  
                  const SizedBox(height: 20),
                  _buildProfileOption(context, Icons.logout, 'Log Out', isDestructive: true, onTap: () async {
                    await FirebaseAuth.instance.signOut();
                    if (context.mounted) {
                       Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                        (Route<dynamic> route) => false,
                      );
                    }
                  }),
                ],
              ),
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: const Color(0xFFC8EFCF),
            elevation: 0,
            currentIndex: 2, // Profile selected
            selectedItemColor: Colors.black87,
            unselectedItemColor: Colors.black54,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            onTap: (index) {
              if (index == 0) {
                Navigator.pop(context); // Go back to Home
              } else if (index == 1) {
                 Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const CareBotScreen()),
                );
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.medical_services_outlined), label: 'Assistant'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        );
      }
    );
  }

  Widget _buildProfileOption(BuildContext context, IconData icon, String title, {bool isDestructive = false, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive ? Colors.red.withOpacity(0.1) : const Color(0xFFC8EFCF).withOpacity(0.5),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: isDestructive ? Colors.red : Colors.green.shade700),
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isDestructive ? Colors.red : Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
