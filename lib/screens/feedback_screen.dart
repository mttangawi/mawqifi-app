import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  bool agreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How was your experience?'), backgroundColor: const Color(0xFF1E5128)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text("Your feedback helps us improve", style: TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 30),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (index) => const Icon(Icons.star_border, size: 40, color: Colors.grey))),
            const SizedBox(height: 30),
            TextField(
              maxLines: 4,
              decoration: InputDecoration(hintText: "Tell us about your parking experience...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), fillColor: Colors.grey.shade100, filled: true),
            ),
            const SizedBox(height: 20),
            CheckboxListTile(
              title: const Text("I agree to the Digital Liability and Property Insurance Agreement"),
              value: agreed,
              onChanged: (val) => setState(() => agreed = val!),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8DA399)),
                child: const Text("Submit", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Skip for now", style: TextStyle(color: Colors.grey))),
          ],
        ),
      ),
    );
  }
}