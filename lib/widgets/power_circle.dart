import 'package:flutter/material.dart';

class PowerCircle extends StatelessWidget {
  const PowerCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        height: 180,
        width: 180,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image(
              image: AssetImage('assets/icons/circle.png'),
              fit: BoxFit.contain,
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Total Power",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  Text(
                    "5.53 kW",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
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
