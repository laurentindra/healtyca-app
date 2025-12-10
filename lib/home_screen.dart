import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:healtyca_app/carebot_screen.dart';
import 'package:healtyca_app/connection_screen.dart';
import 'package:healtyca_app/profile_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), 
      body: Stack(
        children: [
          Positioned(
            left: 5,
            right: 0,
            top: 10,
            height: 700,
            child: Image.asset(
              'assets/Rectangle 52.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 10),
                    // Search bar moved to action buttons
                    const SizedBox(height: 20),
                    _buildDashboard(),
                    const SizedBox(height: 20),
                    _buildActionButtons(context),

                    const SizedBox(height: 20),
                    _buildNewsSection(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildHeader() {
    final user = FirebaseAuth.instance.currentUser;

    return StreamBuilder<DocumentSnapshot>(
      stream: user != null
          ? FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots()
          : null,
      builder: (context, snapshot) {
        String userName = 'User';
        String? photoUrl;
        if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          userName = data['name'] ?? 'User';
          photoUrl = data['photo_url'];
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  'assets/logo-health.png',
                  height: 120,
                ),
                const Icon(Icons.notifications_outlined, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                 CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: photoUrl != null && photoUrl!.isNotEmpty
                      ? NetworkImage(photoUrl!)
                      : null,
                  child: photoUrl == null || photoUrl!.isEmpty 
                      ? const Icon(Icons.person, color: Colors.grey) 
                      : null,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'Welcome, ',
                        style: GoogleFonts.poppins(color: Colors.black87, fontSize: 16),
                        children: [
                          TextSpan(
                            text: '$userName!',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'How is your health?',
                      style: GoogleFonts.poppins(color: Colors.black54, fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildDashboard() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFD8F3DC),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.directions_run, size: 40, color: Colors.black87),
                const SizedBox(height: 10),
                Text('Steps', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
                Text('7,250', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black26)),
                const SizedBox(height: 5),
                Text('Target', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
                Text('10,000', style: GoogleFonts.poppins(fontSize: 14, color: Colors.black26)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFD8F3DC),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircularPercentIndicator(
                    radius: 50.0,
                    lineWidth: 10.0,
                    percent: 0.18,
                    center: Text("18%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
                    progressColor: Colors.green,
                    backgroundColor: Colors.white,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                ),
                const SizedBox(height: 16),
                _buildMacroRow('Protein', '30g', 0.4),
                _buildMacroRow('Fats', '19g', 0.3),
                _buildMacroRow('Carbs', '20g', 0.2),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMacroRow(String label, String value, double percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
              Text(value, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 2),
          LinearProgressIndicator(
            value: percent,
            backgroundColor: Colors.white,
            color: Colors.green.shade300,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        _buildSearchBar(),
        const SizedBox(height: 12),
        _buildActionItem(
          Icons.medical_services_outlined, 
          'Health Assistant',
          onTap: () {
            Navigator.push(
              context as BuildContext, // explicit cast if needed, but in a method context is usually available if passed or using class property
               MaterialPageRoute(builder: (context) => const CareBotScreen()),
            );
          },
        ),
        _buildActionItem(
          Icons.handshake_outlined, 
          'Connection',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ConnectionScreen()),
            );
          },
        ),
        _buildActionItem(Icons.restaurant_menu, 'Meal Tracking'),
        _buildActionItem(Icons.camera_alt_outlined, 'Meal Tracking'),

      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(bottom: 12),
      height: 30, 
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300), 
      ),
      child: const TextField(
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: Colors.grey, size: 24),
          hintText: 'Find...',
          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(bottom: 12), 
        ),
      ),
    );
  }

  Widget _buildActionItem(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(width: 16),
            Text(label, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }


  Widget _buildNewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('News Today', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
            image: const DecorationImage(
              image: NetworkImage('https://via.placeholder.com/300x150'), 
              fit: BoxFit.cover,
            ),
          ),
          child: const Center(child: Text('News Banner Placeholder')),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFFC8EFCF),
      elevation: 0,
      currentIndex: 0, // Home is always 0 here
      selectedItemColor: Colors.black87,
      unselectedItemColor: Colors.black54,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      onTap: (index) {
        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CareBotScreen()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.medical_services_outlined), label: 'Assistant'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Start from top-left
    path.moveTo(0, 0);
    
    // Curve out to the right and down
    path.cubicTo(
      size.width * 0.1, size.height * 0.1, // Control point 1
      size.width * 0.9, size.height * 0.4, // Control point 2 (moved down)
      size.width * 0.6, size.height * 0.6, // End point (moved down)
    );

    // Continue curve to bottom left
    path.quadraticBezierTo(
      size.width * 0.4, size.height * 0.8,
      0, size.height,
    );
    
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

