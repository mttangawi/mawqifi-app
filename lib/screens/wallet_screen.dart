import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Digital Wallet'), backgroundColor: const Color(0xFF1E5128)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // بطاقة الرصيد
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(color: const Color(0xFF1E5128), borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: const [
                  Text("Available Balance", style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 10),
                  Text("350.00 SAR", style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Align(alignment: Alignment.centerLeft, child: Text("Recent Transactions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const SizedBox(height: 15),
            
            // قائمة الحركات
            Expanded(
              child: ListView(
                children: [
                  _buildTransaction("Booking Payment - Ahmed Ali", "+45 SAR", true),
                  _buildTransaction("Parking Fee - Downtown Plaza", "-45 SAR", false),
                  _buildTransaction("Top-up via Mada", "+200 SAR", true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransaction(String title, String amount, bool isPositive) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: isPositive ? Colors.green.shade50 : Colors.red.shade50, child: Icon(isPositive ? Icons.arrow_downward : Icons.arrow_upward, color: isPositive ? Colors.green : Colors.red, size: 18)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: isPositive ? Colors.green : Colors.red)),
    );
  }
}