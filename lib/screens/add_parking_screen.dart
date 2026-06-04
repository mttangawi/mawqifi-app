import 'package:flutter/material.dart';
import 'location_availability_screen.dart'; // Import الشاشة الجديدة

class AddParkingScreen extends StatelessWidget {
  const AddParkingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Spot'), backgroundColor: const Color(0xFF1E5128)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTextField("Spot Title/Label", "e.g. Downtown Plaza Parking"),
            _buildTextField("Hourly Rental Rate (SAR)", "15"),
            _buildTextField("Access Instructions", "Provide detailed instructions..."),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                // الربط للشاشة الجديدة
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LocationAvailabilityScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E5128)),
                child: const Text('Continue to Location', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(decoration: InputDecoration(labelText: label, hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
    );
  }
}