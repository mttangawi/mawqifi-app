import 'package:flutter/material.dart';
import 'driver_explore_screen.dart';
import 'owner_dashboard_screen.dart';

class RoleToggleScreen extends StatefulWidget {
  const RoleToggleScreen({super.key});

  @override
  State<RoleToggleScreen> createState() => _RoleToggleScreenState();
}

class _RoleToggleScreenState extends State<RoleToggleScreen> {
  // هنا نحدد الدور الافتراضي
  String selectedRole = 'driver'; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              const Text('Who Are You?', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A))),
              const Text('Choose your role to customize your experience', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 50),

              // بطاقة السائق
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedRole = 'driver';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: selectedRole == 'driver' ? const Color(0xFFE8F5E9) : const Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: selectedRole == 'driver' ? const Color(0xFF1E5128) : Colors.transparent, width: 2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.directions_car, size: 40, color: Color(0xFF1E5128)),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('I am a Driver', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('I want to find and book a parking spot', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // بطاقة المالك
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedRole = 'owner';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: selectedRole == 'owner' ? const Color(0xFFE8F5E9) : const Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: selectedRole == 'owner' ? const Color(0xFF1E5128) : Colors.transparent, width: 2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.vpn_key, size: 40, color: Color(0xFF1E5128)),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('I am a Parking Owner', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('I want to rent out my empty parking space', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),
              
              // زر المتابعة - المنطق هنا هو الأهم
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // التحقق من المتغير بعد الضغط
                    if (selectedRole == 'driver') {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const DriverExploreScreen()));
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const OwnerDashboardScreen()));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E5128),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Continue', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}