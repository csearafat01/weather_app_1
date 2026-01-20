import 'package:flutter/material.dart';

class BottomCardItem extends StatelessWidget {
  final String title;

  const BottomCardItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Colors.white, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Row(
                  children: [
                    Image.asset('assets/icons/setting_charge.png', height: 20, width: 20),
                    const SizedBox(width: 4),
                    const Text(
                      '495.505 kWp / 440 kW',
                      style: TextStyle(fontSize: 12, color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 3.5,
              children: [
                _buildInfoTile('assets/icons/blue_charge.png', 'Lifetime Energy', '352.96 MWh'),
                _buildInfoTile('assets/icons/Group_timer.png', 'Today Energy', '273.69 kWh'),
                _buildInfoTile('assets/icons/Group7.png', 'Prev. Meter Energy', '0.00 MWh'),
                _buildInfoTile('assets/icons/Group6.png', 'Live Power', '352.96 MWh'),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(String iconPath, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.lightBlue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.asset(iconPath, height: 20, width: 20),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
