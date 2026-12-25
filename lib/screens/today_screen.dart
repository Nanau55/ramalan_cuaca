import 'package:flutter/material.dart';

import '../data/dummy_weather_data.dart';
import '../models/weather_models.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weather_background.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  int _selected = 4; // 12:00

  String _label(WeatherConditionType c) => switch (c) {
    WeatherConditionType.heavyRain => 'Hujan deras',
    WeatherConditionType.storm => 'Badai petir',
    WeatherConditionType.lightRain => 'Hujan ringan',
    WeatherConditionType.cloudy => 'Berawan',
    WeatherConditionType.sunny => 'Cerah',
  };

  Widget _glass(Widget child) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(24),
    ),
    child: child,
  );

  Widget _detail(IconData icon, String title, String value) => SizedBox(
    width: 130,
    child: Column(
      children: [
        Icon(icon, color: Colors.white),
        Text(title),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final hour = DummyWeatherData.hourly[_selected];

    return WeatherBackground(
      condition: hour.condition,
      child: SafeArea(
        bottom: false,
        child: DefaultTextStyle.merge(
          style: const TextStyle(color: Colors.white),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                children: [
                  const Text(
                    DummyWeatherData.location,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                  ),
                  const Text('Senin, 1 Januari 2024'),
                  const SizedBox(height: 48),
                  Text(
                    '${hour.temp.round()}°',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 128, fontWeight: FontWeight.w300),
                  ),
                  Text(
                    '${_label(hour.condition)}  23° / 32°',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 72),

                  // Per jam: ketuk untuk mengganti cuaca
                  _glass(
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final (i, h) in DummyWeatherData.hourly.indexed)
                            GestureDetector(
                              onTap: () => setState(() => _selected = i),
                              child: Container(
                                width: 82,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: i == _selected
                                      ? const Color(0xFF1D6FE0)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Column(
                                  children: [
                                    Text(h.time),
                                    const SizedBox(height: 8),
                                    Icon(conditionIcon(h.condition), color: Colors.white),
                                    const SizedBox(height: 8),
                                    Text('${h.temp.round()}°', style: const TextStyle(fontSize: 20)),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  _glass(
                    Column(
                      children: [
                        for (final d in DummyWeatherData.daily)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(child: Text(d.dayLabel)),
                                Icon(conditionIcon(d.condition), color: Colors.white),
                                const SizedBox(width: 16),
                                Text('${d.minTemp.round()}° / ${d.maxTemp.round()}°'),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  _glass(
                    Wrap(
                      alignment: WrapAlignment.spaceAround,
                      runSpacing: 16,
                      children: [
                        _detail(Icons.water_drop_outlined, 'Kelembaban', '80%'),
                        _detail(Icons.thunderstorm_outlined, 'Curah hujan', '23.4 mm'),
                        _detail(Icons.air_rounded, 'Angin', '9 km/h'),
                        _detail(Icons.speed_rounded, 'Tekanan', '1008 hPa'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}