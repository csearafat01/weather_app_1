
import 'package:flutter/material.dart';

class WeatherTimeCard extends StatelessWidget {
  final String time;
  final String temp;
  final String wind;
  final String energy;
  final IconData icon;

  const WeatherTimeCard({
    super.key,
    required this.time,
    required this.temp,
    required this.wind,
    required this.energy,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue.shade50,
                  radius: 25,
                  child: Icon(icon, color: Colors.blue, size: 30),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(temp, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const Text('Module\\nTemperature', style: TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(wind, style: const TextStyle(fontWeight: FontWeight.bold)),
                     const Text('Wind & Direction', style: TextStyle(color: Colors.grey, fontSize: 10)),
                   ],
                 ),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(energy, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text('Effective Irradition', style: TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
              ],
            ),
            Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
