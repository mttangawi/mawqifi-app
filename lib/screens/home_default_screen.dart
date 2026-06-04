import 'package:flutter/material.dart';
import 'login_screen.dart';

class HomeDefaultScreen extends StatelessWidget {
  const HomeDefaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              // كلمة Mawqifi باللون الأخضر
              const Text(
                'Mawqifi',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF1E5128)),
              ),
              const SizedBox(height: 40),
              // أيقونة السيارة داخل الدائرة الخضراء الفاتحة
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9), // أخضر فاتح جداً
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.directions_car_outlined, size: 100, color: Color(0xFF1E5128)),
              ),
              const SizedBox(height: 60),
              const Text(
                'Find Private Parking Instantly',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A)),
              ),
              const SizedBox(height: 15),
              const Text(
                'Share your parking space or find one nearby in seconds',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const Spacer(),
              // زر Get Started
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E5128),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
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