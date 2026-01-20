import 'package:flutter/material.dart';

class YesterdayTodayCard extends StatelessWidget {
  const YesterdayTodayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> dataRows = [
      {'label': 'AC Max Power', 'yesterday': '1636.50 kW', 'today': '2121.88 kW'},
      {'label': 'Net Energy', 'yesterday': '6439.16 kWh', 'today': '4875.77 kWh'},
      {'label': 'Specific Yield', 'yesterday': '1.25 kWh/kWp', 'today': '0.94 kWh/kWp'},
      {'label': 'Net Energy', 'yesterday': '6439.16 kWh', 'today': '4875.77 kWh'},
      {'label': 'Specific Yield', 'yesterday': '1.25 kWh/kWp', 'today': '0.94 kWh/kWp'},
    ];

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: const [
                Expanded(
                  flex: 2, // Giver more space for the label column
                  child: SizedBox(),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Yesterday's Data",
                    style: TextStyle(fontWeight: FontWeight.normal),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Today's Data",
                    style: TextStyle(fontWeight: FontWeight.normal),
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...dataRows.asMap().entries.map((entry) {
              int index = entry.key;
              var rowData = entry.value;
              return _buildDataRow(
                  rowData['label']!,
                  rowData['yesterday']!,
                  rowData['today']!,
                  index);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String yesterdayValue, String todayValue, int index) {
    final rowColor = index.isEven ? Colors.grey.shade100 : Colors.white;

    return Container(
      color: rowColor,
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
          ),
          Expanded(
            flex: 2,
            child: Text(
              yesterdayValue,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              todayValue,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
