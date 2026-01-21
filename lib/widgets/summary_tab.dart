import 'package:flutter/material.dart';
import 'package:weather_app_1/widgets/bottom_grid.dart';
import 'package:weather_app_1/widgets/power_circle.dart';

class SummaryTab extends StatefulWidget {
  const SummaryTab({super.key});

  @override
  State<SummaryTab> createState() => _SummaryTabState();
}

class _SummaryTabState extends State<SummaryTab> {
  int _sourceLoadIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: const Text('Electricity', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
              const Divider(),
              const SizedBox(height: 16),
              const PowerCircle(),
              const SizedBox(height: 16),
              _buildSourceLoadToggle(),
              const SizedBox(height: 16),
              _buildDataRow('assets/icons/solar-cell.png', 'Data View', 'Active', '55505.63', '58805.63', const Color(0xFFE5F4FE), const Color(0xFF8A9BEE)),
              const SizedBox(height: 8),
              _buildDataRow('assets/icons/generator.png', 'Data Type 2', 'Active', '55505.63', '58805.63', const Color(0xFFE5F4FE), Colors.orange),
              const SizedBox(height: 8),
              _buildDataRow('assets/icons/power.png', 'Data Type 3', 'Inactive', '55505.63', '58805.63', const Color(0xFFE5F4FE), const Color(0xFF8A9BEE)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const BottomGrid(),
      ],
    );
  }

  Widget _buildSourceLoadToggle() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: ToggleButtons(
          isSelected: [_sourceLoadIndex == 0, _sourceLoadIndex == 1],
          onPressed: (index) {
            setState(() {
              _sourceLoadIndex = index;
            });
          },
          borderRadius: BorderRadius.circular(20),
          selectedColor: Colors.white,
          fillColor: Colors.blue,
          color: Colors.black,
          renderBorder: false,
          children: const [
            Padding(padding: EdgeInsets.symmetric(horizontal: 60), child: Text('Source')),
            Padding(padding: EdgeInsets.symmetric(horizontal: 60), child: Text('Load')),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String iconPath, String title, String status, String data1, String data2, Color bgColor, Color indicatorColor) {
    return Card(
      color: bgColor,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          children: [
            Image.asset(iconPath, height: 40, width: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        color: indicatorColor,
                      ),
                      const SizedBox(width: 4),
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Text('($status)', style: TextStyle(fontSize: 10, color: status == 'Active' ? Colors.green : Colors.red)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Table(
                    columnWidths: const {
                      0: IntrinsicColumnWidth(),
                      1: FixedColumnWidth(12),
                    },
                    children: [
                      TableRow(
                        children: [
                          const Text('Data 1', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          const Text(':', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(data1, style: const TextStyle(fontSize: 12, color: Colors.black)),
                        ],
                      ),
                      TableRow(
                        children: [
                          const Text('Data 2', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          const Text(':', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(data2, style: const TextStyle(fontSize: 12, color: Colors.black)),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
