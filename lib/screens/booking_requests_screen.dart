import 'package:flutter/material.dart';

class BookingRequestsScreen extends StatelessWidget {
  const BookingRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Requests', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildRequestCard(context, "Fahad Abdullah", "Toyota Camry 2022", "Tomorrow, 2:00 PM - 5:00 PM", "45 SAR"),
          _buildRequestCard(context, "Noura Hassan", "Honda Accord 2021", "June 5, 9:00 AM - 1:00 PM", "60 SAR"),
          _buildRequestCard(context, "Omar Saleh", "Nissan Altima 2023", "June 6, 3:00 PM - 7:00 PM", "60 SAR"),
        ],
      ),
    );
  }

  Widget _buildRequestCard(BuildContext context, String name, String car, String time, String payout) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: const Color(0xFFE8F5E9), child: Text(name[0], style: const TextStyle(color: Color(0xFF1E5128)))),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(car, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                  ],
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 5),
                Text(time, style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Payout:", style: TextStyle(color: Colors.grey)),
                Text(payout, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E5128), fontSize: 16)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Text("Reject"))),
                const SizedBox(width: 12),
                Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E5128), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Text("Accept", style: TextStyle(color: Colors.white)))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}