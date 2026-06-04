import 'package:flutter/material.dart';

class LocationAvailabilityScreen extends StatefulWidget {
  const LocationAvailabilityScreen({super.key});

  @override
  State<LocationAvailabilityScreen> createState() => _LocationAvailabilityScreenState();
}

class _LocationAvailabilityScreenState extends State<LocationAvailabilityScreen> {
  // حالة الأيام
  Map<String, bool> days = {
    "Sunday": true, "Monday": true, "Tuesday": true, "Wednesday": true, 
    "Thursday": true, "Friday": false, "Saturday": false
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Location & Availability'), backgroundColor: const Color(0xFF1E5128)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Set Location", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              height: 200, width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
              child: const Center(child: Icon(Icons.location_on, size: 50, color: Color(0xFF1E5128))),
            ),
            const SizedBox(height: 20),
            const Text("Availability Hours", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...days.keys.map((day) => SwitchListTile(
              title: Text(day),
              subtitle: const Text("08:00 - 22:00"),
              value: days[day]!,
              activeColor: const Color(0xFF1E5128),
              onChanged: (val) => setState(() => days[day] = val),
            )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E5128)),
                child: const Text("Publish Spot", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}