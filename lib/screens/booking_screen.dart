import 'package:flutter/material.dart';
import 'feedback_screen.dart'; // إضافة الـ Import الخاص بشاشة التقييم

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Review & Pay', style: TextStyle(color: Color(0xFF0D1B2A), fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // بطاقة ملخص تفاصيل الحجز
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildSummaryRow("Parking Spot", "Al-Haram Private Spot"),
                    const Divider(height: 24),
                    _buildSummaryRow("Duration", "2 Hours (14:00 - 16:00)"),
                    const Divider(height: 24),
                    _buildSummaryRow("Rate", "SAR 15 / hour"),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('SAR 30.00', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E5128))),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              const Text('Select Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              
              // خيارات الدفع
              _buildPaymentOption(Icons.apple, "Apple Pay", isSelected: true),
              const SizedBox(height: 12),
              _buildPaymentOption(Icons.credit_card, "Mada / Visa Card", isSelected: false),
              
              const Spacer(),
              
              // زر تأكيد الحجز
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        title: const Icon(Icons.check_circle, size: 60, color: Color(0xFF1E5128)),
                        content: const Text(
                          'Booking Confirmed!\nYour parking space has been reserved successfully.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                        actions: [
                          Center(
                            child: TextButton(
                              onPressed: () {
                                Navigator.pop(context); // إغلاق رسالة الحوار
                                // الانتقال لشاشة التقييم
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const FeedbackScreen()),
                                );
                              },
                              child: const Text('Great!', style: TextStyle(color: Color(0xFF1E5128), fontWeight: FontWeight.bold, fontSize: 16)),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E5128),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Confirm Payment & Book', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.black54)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0D1B2A))),
      ],
    );
  }

  Widget _buildPaymentOption(IconData icon, String name, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? const Color(0xFF1E5128) : Colors.grey.shade300, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? const Color(0xFF1E5128) : Colors.black87),
          const SizedBox(width: 15),
          Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const Spacer(),
          if (isSelected) const Icon(Icons.check_circle, color: Color(0xFF1E5128))
        ],
      ),
    );
  }
}