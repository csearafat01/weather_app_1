
import 'package:flutter/material.dart';
import 'package:weather_app_1/pages/power_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('1st Page'),
        actions: [IconButton(icon: const Icon(Icons.notifications), onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PowerDetailsPage()),
              );
            },
            child: const Text('2nd Page Navigate'),
          ),
          const SizedBox(height: 16),
          _buildTopGrid(),
          const SizedBox(height: 16),
          _buildWeatherCard(),
          const SizedBox(height: 16),
          _buildYesterdayTodayCard(),
          const SizedBox(height: 16),
          _buildModuleInfoCard(),
          const SizedBox(height: 16),
          _buildBottomCards(),
        ],
      ),
    );
  }

  Widget _buildTopGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 1.5,
      children: [
        _buildTopGridItem('assets/icons/power.png', '10000 kW', 'Live AC Power'),
        _buildTopGridItem('assets/icons/factory.png', '82.58 %', 'Plant Generation'),
        _buildTopGridItem('assets/icons/flash_on.png', '85.61 %', 'LIVE PR'),
        _buildTopGridItem('assets/icons/energy_savings_leaf.png', '27.58 %', 'Cumulative PR'),
        _buildTopGridItem('assets/icons/solar_power.png', '10000 h', 'Actual PV'),
        _buildTopGridItem('assets/icons/electric_meter.png', '10000 kWh', 'Total Energy'),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, height: 20, width: 20, color: Colors.green),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCard() {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Column(
              children: [
                Text('17°C', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text('Module\\nTemperature', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
            Image.asset('assets/icons/thermostat.png', height: 40, width: 40, color: Colors.blue),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('26 MPH / NW', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Wind Speed & Direction', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      SizedBox(height: 8),
                      Text('15.20 w/m²', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Effective Irradition', style: TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Image.asset('assets/icons/wb_cloudy.png', height: 30, width: 30, color: Colors.orange),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildYesterdayTodayCard() {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("Yesterday's Data", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Today's Data", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(height: 20),
            _buildDataRow('AC Max Power', '1636.50 kW', '2121.88 kW'),
            _buildDataRow('Net Energy', '6439.16 kWh', '4875.77 kWh'),
            _buildDataRow('Specific Yield', '1.25 kWh/kWp', '0.94 kWh/kWp'),
            _buildDataRow('Net Energy', '6439.16 kWh', '4875.77 kWh'),
            _buildDataRow('Specific Yield', '1.25 kWh/kWp', '0.94 kWh/kWp'),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String yesterdayValue, String todayValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(yesterdayValue, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Text(todayValue, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildModuleInfoCard() {
    return Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              const Text('Total Num of PV Module : 6372 pcs. (585 Wp each)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 4,
                  children: [
                    _buildInfoTile('assets/icons/solar_power.png', 'Total AC Capacity', '3000 KW'),
                    _buildInfoTile('assets/icons/solar_power.png', 'Total DC Capacity', '3.727 MWp'),
                    _buildInfoTile('assets/icons/calendar_today.png', 'Date of Commissioning', '17/07/2024'),
                    _buildInfoTile('assets/icons/settings.png', 'Number of Inverter', '30'),
                  ])
            ])));
  }

  Widget _buildInfoTile(String iconPath, String label, String value) {
    return Row(
      children: [
        Image.asset(iconPath, height: 20, width: 20, color: Colors.blue),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ])
      ],
    );
  }

  Widget _buildBottomCards() {
    return Column(
      children: [
        _buildBottomCardItem('LT_01'),
        const SizedBox(height: 8),
        _buildBottomCardItem('LT_01'),
      ],
    );
  }

  Widget _buildBottomCardItem(String title) {
    return Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Colors.blue, width: 2)),
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const Text('495.505 kWp / 440 kW', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ]),
              const SizedBox(height: 16),
              GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 3,
                  children: [
                    _buildBottomInfoTile('assets/icons/energy_savings_leaf.png', 'Lifetime Energy', '352.96 MWh'),
                    _buildBottomInfoTile('assets/icons/today.png', 'Today Energy', '273.69 kWh'),
                    _buildBottomInfoTile('assets/icons/history.png', 'Prev. Meter Energy', '0.00 MWh'),
                    _buildBottomInfoTile('assets/icons/power.png', 'Live Power', '352.96 MWh'),
                  ])
            ])));
  }

  Widget _buildBottomInfoTile(String iconPath, String label, String value) {
    return Row(
      children: [
        Image.asset(iconPath, height: 20, width: 20, color: Colors.orange),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ])
      ],
    );
  }
}
