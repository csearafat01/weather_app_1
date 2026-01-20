import 'package:flutter/material.dart';

class ModuleInfoCard extends StatelessWidget {
  const ModuleInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            height: 40,
            width: double.infinity,

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/icons/solar-cell.png', height: 24, width: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'Total Num of PV Module : 6372 pcs. (585 Wp each)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 3.5,
            children: [
              _buildInfoTile('assets/icons/ac.png', 'Total AC Capacity', '3000 KW'),
              _buildInfoTile('assets/icons/dc.png', 'Total DC Capacity', '3.727 MWp'),
              _buildInfoTile('assets/icons/calender.png', 'Date of Commissioning', '17/07/2024'),
              _buildInfoTile('assets/icons/number.png', 'Number of Inverter', '30'),
              _buildInfoTile('assets/icons/ac.png', 'Total AC Capacity', '3000 KW'),
              _buildInfoTile('assets/icons/dc.png', 'Total DC Capacity', '3.727 MWp'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInfoTile(String iconPath, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.lightBlue.shade50,
              borderRadius: BorderRadius.circular(5),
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
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
