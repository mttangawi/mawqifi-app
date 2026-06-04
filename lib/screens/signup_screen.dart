import 'package:flutter/material.dart';
import 'role_toggle_screen.dart'; // الانتقال لاختيار الدور

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView( // لضمان عدم ظهور خطأ overflow عند ظهور الكيبورد
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                const Text(
                  'Create Account',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A)),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Join Mawqifi today',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                
                // حقل الاسم الكامل
                const Text('Full Name', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    filled: true, 
                    fillColor: const Color(0xFFF5F5F5), 
                    hintText: 'Enter your full name', 
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                  )
                ),
                
                const SizedBox(height: 20),
                
                // حقل رقم الجوال
                const Text('Phone Number', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    filled: true, 
                    fillColor: const Color(0xFFF5F5F5), 
                    hintText: '05XXXXXXXX', 
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                  )
                ),
                
                const SizedBox(height: 20),
                
                // حقل الإيميل
                const Text('Email Address', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    filled: true, 
                    fillColor: const Color(0xFFF5F5F5), 
                    hintText: 'your.email@example.com', 
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                  )
                ),
                
                const SizedBox(height: 20),
                
                // حقل الباسورد
                const Text('Create Password', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(
                  obscureText: true, 
                  decoration: InputDecoration(
                    filled: true, 
                    fillColor: const Color(0xFFF5F5F5), 
                    hintText: 'Min. 8 characters', 
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                  )
                ),
                
                const SizedBox(height: 40),
                
                // زر إنشاء الحساب والمتابعة
                SizedBox(
                  width: double.infinity, 
                  height: 55, 
                  child: ElevatedButton(
                    onPressed: () {
                      // بعد التسجيل ننتقل مباشرة لاختيار الدور (سائق أو مالك)
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const RoleToggleScreen())
                      );
                    }, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E5128), 
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                    ), 
                    child: const Text('Create Account & Continue', style: TextStyle(fontSize: 18, color: Colors.white))
                  )
                ),
                
                const SizedBox(height: 30),
                
                // رابط العودة لتسجيل الدخول
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context), // العودة للشاشة السابقة (Login)
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(text: "Already have an account? ", style: TextStyle(color: Colors.black)), 
                          TextSpan(text: "Log in", style: TextStyle(color: Color(0xFF1E5128), fontWeight: FontWeight.bold))
                        ]
                      )
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}