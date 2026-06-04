import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'otp_screen.dart';
import 'role_toggle_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              const Text(
                'Welcome Back',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A)),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sign in to continue to Mawqifi',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              
              // حقل الإيميل
              const Text('Email or Phone', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  filled: true, 
                  fillColor: const Color(0xFFF5F5F5), 
                  hintText: 'Enter your email or phone', 
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                )
              ),
              
              const SizedBox(height: 20),
              
              // حقل الباسورد
              const Text('Password', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                obscureText: true, 
                decoration: InputDecoration(
                  filled: true, 
                  fillColor: const Color(0xFFF5F5F5), 
                  hintText: 'Enter your password', 
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                )
              ),
              
              const SizedBox(height: 16),
              const Text('Forgot Password?', style: TextStyle(color: Color(0xFF1E5128), fontWeight: FontWeight.bold)),
              
              const SizedBox(height: 30),
              
              // زر تسجيل الدخول (يذهب لاختيار الدور)
              SizedBox(
                width: double.infinity, 
                height: 55, 
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const RoleToggleScreen()));
                  }, 
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E5128), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), 
                  child: const Text('Login', style: TextStyle(fontSize: 18, color: Colors.white))
                )
              ),
              
              const SizedBox(height: 15),
              
              // زر نفاذ (يذهب لصفحة الـ OTP)
              SizedBox(
                width: double.infinity, 
                height: 55, 
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const OtpScreen()));
                  }, 
                  icon: const Icon(Icons.verified_user_outlined, color: Color(0xFF1E5128)), 
                  label: const Text('Login via Nafath (SSO)', style: TextStyle(fontSize: 16, color: Color(0xFF1E5128))), 
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF1E5128)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))
                )
              ),
              
              const Spacer(),
              
              // رابط إنشاء حساب
              Center(
                child: TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen())),
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(text: "Don't have an account? ", style: TextStyle(color: Colors.black)), 
                        TextSpan(text: "Sign Up", style: TextStyle(color: Color(0xFF1E5128), fontWeight: FontWeight.bold))
                      ]
                    )
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}