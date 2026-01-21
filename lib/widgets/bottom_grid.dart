import 'package:flutter/material.dart';

class BottomGrid extends StatelessWidget {
  const BottomGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 3.0, // Adjust for a more rectangular shape
      children: [
        _buildGridItem('assets/icons/chart.png', 'Analysis Pro'),
        _buildGridItem('assets/icons/generator.png', 'G. Generator'),
        _buildGridItem('assets/icons/charge.png', 'Plant Summery'),
        _buildGridItem('assets/icons/fire.png', 'Natural Gas'),
        _buildGridItem('assets/icons/generator.png', 'D. Generator'),
        _buildGridItem('assets/icons/faucet.png', 'Water Process'),
      ],
    );
  }

  Widget _buildGridItem(String iconPath, String label) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(iconPath, height: 28, width: 28),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
