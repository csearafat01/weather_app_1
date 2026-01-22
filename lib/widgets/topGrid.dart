import 'package:flutter/material.dart';

class TopGrid extends StatelessWidget {
  const TopGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 1.8, // Maintained aspect ratio
      children: [
        _buildTopGridItem('assets/icons/green_charge.png', '10000 kW', 'Live AC Power'),
        _buildTopGridItem('assets/icons/Group4.png', '82.58 %', 'Plant Generation'),
        _buildTopGridItem('assets/icons/Group3.png', '85.61 %', 'Live PR'),
        _buildTopGridItem('assets/icons/Group1.png', '27.58 %', 'Cumulative PR'),
        _buildTopGridItem('assets/icons/Group5.png', '10000 ৳', 'Return PV(Till Today)'),
        _buildTopGridItem('assets/icons/Group2.png', '10000 kWh', 'Total Energy'),
      ],
    );
  }

  Widget _buildTopGridItem(String iconPath, String value, String label) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, height: 24, width: 24),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(value,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label,
                        style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
