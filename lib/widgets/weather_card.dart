import 'dart:async';

import 'package:flutter/material.dart';

class WeatherCard extends StatefulWidget {
  const WeatherCard({super.key});

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  late PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;

  final List<Map<String, dynamic>> weatherData = [
    {
      'temp': '17°C',
      'tempIcon': 'assets/icons/temp_17.png',
      'conditionIcon': 'assets/icons/cloudySun.png',
      'wind': '26 MPH / NW',
      'irradiation': '15.20 w/m²',
      'gradientColors': [const Color(0xFF8A9BEE), const Color(0xFF6A79D8)]
    },
    {
      'temp': '30°C',
      'tempIcon': 'assets/icons/temp_red.png',
      'conditionIcon': 'assets/icons/sun.png',
      'wind': '15 MPH / SE',
      'irradiation': '25.50 w/m²',
      'gradientColors': [const Color(0xFF8A9BEE), const Color(0xFF6A79D8)]
    },
    {
      'temp': '19°C',
      'tempIcon': 'assets/icons/temp_19.png',
      'conditionIcon': 'assets/icons/moon.png',
      'wind': '10 MPH / N',
      'irradiation': '5.30 w/m²',
      'gradientColors': [const Color(0xFF8A9BEE), const Color(0xFF6A79D8)]
    }
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_currentPage < weatherData.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 105.0,
        child: PageView.builder(
          controller: _pageController,
          itemCount: weatherData.length,
          onPageChanged: (int page) {
            setState(() {
              _currentPage = page;
            });
          },
          itemBuilder: (context, index) {
            final data = weatherData[index];
            return Stack(
              children: [
                // Background and Content (Bottom Layer)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: data['gradientColors'],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 180), // Space for the white part
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10), // Reduced padding
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    data['wind'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const Text(
                                    'Wind Speed & Direction',
                                    style: TextStyle(
                                        fontSize: 9, color: Colors.white70),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    data['irradiation'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const Text(
                                    'Effective Irradiation',
                                    style: TextStyle(
                                        fontSize: 9, color: Colors.white70),
                                  ),
                                ],
                              ),
                              Image.asset(
                                data['conditionIcon'],
                                height: 55, // Reduced icon size
                                width: 55, // Reduced icon size
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // White Foreground and Content (Top Layer)
                Container(
                  width: 180,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 4), // Reduced padding
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              data['temp'],
                              style: const TextStyle(
                                fontSize: 24, // Reduced font size
                                fontWeight: FontWeight.bold,
                                //color: Color(0xFF0095FF),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Module\nTemperature',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 10, color: Colors.grey), // Reduced font size
                            ),
                          ],
                        ),
                        const SizedBox(width: 60),
                        Image.asset(
                          data['tempIcon'],
                          height: 90, // Reduced icon size
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
