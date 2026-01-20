import 'package:flutter/material.dart';
import 'package:weather_app_1/widgets/power_circle.dart';

class PowerDetailsPage extends StatefulWidget {
  const PowerDetailsPage({super.key});

  @override
  State<PowerDetailsPage> createState() => _PowerDetailsPageState();
}

class _PowerDetailsPageState extends State<PowerDetailsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _sourceLoadIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text('1st Page Navigate'), Icon(Icons.arrow_forward)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blue,
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,
                tabs: const [
                  Tab(text: 'Summary'),
                  Tab(text: 'SLD'),
                  Tab(text: 'Data'),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSummaryTab(),
                const Center(child: Text('SLD Page')),
                const Center(child: Text('Data Page')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Card(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Electricity', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 16),
                const PowerCircle(),
                const SizedBox(height: 16),
                ToggleButtons(
                  isSelected: [_sourceLoadIndex == 0, _sourceLoadIndex == 1],
                  onPressed: (index) {
                    setState(() {
                      _sourceLoadIndex = index;
                    });
                  },
                  borderRadius: BorderRadius.circular(20),
                  selectedColor: Colors.white,
                  fillColor: Colors.blue,
                  children: const [
                    Padding(padding: EdgeInsets.symmetric(horizontal: 60), child: Text('Source')),
                    Padding(padding: EdgeInsets.symmetric(horizontal: 60), child: Text('Load')),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDataRow('assets/icons/solar_power.png', 'Data View', 'Active', '55505.63', '58805.63', Colors.blue),
                const Divider(),
                _buildDataRow('assets/icons/battery_full.png', 'Data Type 2', 'Active', '55505.63', '58805.63', Colors.orange),
                const Divider(),
                _buildDataRow('assets/icons/power_settings_new.png', 'Data Type 3', 'Inactive', '55505.63', '58805.63', Colors.blue),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildBottomGrid(),
      ],
    );
  }

  Widget _buildDataRow(String iconPath, String title, String status, String data1, String data2, Color iconBgColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: iconBgColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Image.asset(iconPath, height: 20, width: 20, color: iconBgColor),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 4),
                  Text('[$status]', style: TextStyle(fontSize: 10, color: status == 'Active' ? Colors.green : Colors.red)),
                ],
              ),
              Text('Data 1       : $data1', style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text('Data 2       : $data2', style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildBottomGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: [
        _buildGridItem('assets/icons/analytics.png', 'Analysis Pro'),
        _buildGridItem('assets/icons/settings.png', 'G. Generator'),
        _buildGridItem('assets/icons/summarize.png', 'Plant Summary'),
        _buildGridItem('assets/icons/local_gas_station.png', 'Natural Gas'),
        _buildGridItem('assets/icons/settings.png', 'D. Generator'),
        _buildGridItem('assets/icons/water.png', 'Water Process'),
      ],
    );
  }

  Widget _buildGridItem(String iconPath, String label) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(iconPath, height: 24, width: 24, color: Colors.blueAccent),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
