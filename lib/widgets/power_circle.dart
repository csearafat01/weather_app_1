// widgets/power_circle.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PowerCircle extends StatelessWidget {
  const PowerCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 180,
        width: 180,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 10),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Total Power",
                  style: TextStyle(fontSize: 14, color: Colors.grey)),
              Text("5.53 kW",
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
