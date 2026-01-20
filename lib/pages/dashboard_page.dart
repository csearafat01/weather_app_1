import 'package:flutter/material.dart';
import 'package:weather_app_1/pages/power_details_page.dart';
import 'package:weather_app_1/widgets/bottom_card_item.dart';
import 'package:weather_app_1/widgets/module_info_card.dart';
import 'package:weather_app_1/widgets/topGrid.dart';
import 'package:weather_app_1/widgets/weather_card.dart';
import 'package:weather_app_1/widgets/yesterday_today_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9E4F1),
      appBar: AppBar(
        leading: IconButton(
          icon: Image.asset('assets/icons/arrow_left.png', width: 24, height: 24),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('1st Page', style: TextStyle(fontSize: 24, color: Colors.black)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Image.asset('assets/icons/bell.png', width: 24, height: 24),
            onPressed: () {},
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PowerDetailsPage()),
              );
            },
            child: const Text('2nd Page Navigate  >', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          const TopGrid(),
          const SizedBox(height: 16),
          const WeatherCard(),
          const SizedBox(height: 16),
          const YesterdayTodayCard(),
          const SizedBox(height: 16),
          const ModuleInfoCard(),
          const SizedBox(height: 16),
          const BottomCardItem(title: 'LT_01'),
          const SizedBox(height: 8),
          const BottomCardItem(title: 'LT_01'),
        ],
      ),
    );
  }
}
