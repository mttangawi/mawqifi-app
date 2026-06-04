import 'package:flutter/material.dart';
import 'parking_details_screen.dart';
import 'profile_screen.dart'; // لا تنسى الـ Import

class DriverExploreScreen extends StatelessWidget {
  const DriverExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: const Color(0xFFE5E9F0), child: Center(child: Opacity(opacity: 0.3, child: Icon(Icons.map, size: 300, color: const Color(0xFF1E5128))))),
          
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 55,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                          child: Row(children: const [Icon(Icons.search, color: Color(0xFF1E5128)), SizedBox(width: 10), Expanded(child: TextField(decoration: InputDecoration(hintText: 'Search...', border: InputBorder.none)))]),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // أيقونة الملف الشخصي
                      IconButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen())),
                        icon: const CircleAvatar(backgroundColor: Color(0xFF1E5128), child: Icon(Icons.person, color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          Positioned(
            bottom: 30, left: 20, right: 20,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
              child: Row(
                children: [
                  Container(width: 80, height: 80, decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.local_parking, size: 40, color: Color(0xFF1E5128))),
                  const SizedBox(width: 15),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Al-Haram Parking', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), Text('SAR 15/hour', style: TextStyle(color: Color(0xFF1E5128), fontWeight: FontWeight.bold))])),
                  ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ParkingDetailsScreen())), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E5128)), child: const Text('View', style: TextStyle(color: Colors.white))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}