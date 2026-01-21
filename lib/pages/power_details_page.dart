import 'package:flutter/material.dart';
import 'package:weather_app_1/widgets/tab_bar_view.dart';

class PowerDetailsPage extends StatelessWidget {
  const PowerDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        leading: IconButton(
          icon: Image.asset('assets/icons/arrow_left.png', width: 24, height: 24),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('2nd Page', style: TextStyle(fontSize: 20, color: Colors.black)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Image.asset('assets/icons/bell.png', width: 24, height: 24),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(context).pop(),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text('1st Page Navigate'), Icon(Icons.arrow_forward)],
              ),
            ),
          ),
          const Expanded(child: TabBarViewWidget()),
        ],
      ),
    );
  }
}
