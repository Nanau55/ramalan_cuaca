import 'package:flutter/material.dart';

import '../data/dummy_weather_data.dart';
import '../models/weather_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/cute_cloud_mascot.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  int _selectedHourIndex = 0;
  bool _isRefreshing = false;

  Future<void> _refreshWeather() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() => _isRefreshing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data cuaca Surakarta diperbarui'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedHour = DummyWeatherData.hourly[_selectedHourIndex];

    return RefreshIndicator(
      onRefresh: _refreshWeather,
      color: AppColors.primaryBlue,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 600;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  isCompact ? 16 : 24,
                  14,
                  isCompact ? 16 : 24,
                  28,
                ),
                children: [
                  // Header Lokasi + Tombol Refresh
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.softBlueBg,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.location_on,
                          color: AppColors.primaryBlue,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DummyWeatherData.location,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                                letterSpacing: -0.4,
                              ),
                            ),
                            Text(
                              'Senin, 2024-01-01',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Material(
                        color: AppColors.surfaceWhite,
                        shape: const CircleBorder(),
                        elevation: 1,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _refreshWeather,
                          child: Padding(
                            padding: const EdgeInsets.all(11),
                            child: AnimatedRotation(
                              turns: _isRefreshing ? 1 : 0,
                              duration: const Duration(milliseconds: 600),
                              child: const Icon(
                                Icons.refresh_rounded,
                                color: AppColors.textPrimary,
                                size: 21,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Hero Card Cuaca Utama
                  SoftCard(
                    gradientColors: const [
                      Color(0xFFF6F9FF),
                      Color(0xFFEEF3FF),
                    ],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceWhite,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.circle,
                                          size: 8,
                                          color: AppColors.accentIndigo,
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'Hujan Lebat',
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.accentIndigo,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    '${selectedHour.temp.toStringAsFixed(1)}°C',
                                    style: const TextStyle(
                                      fontSize: 44,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                      letterSpacing: -1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'Min 23.3°C / Max 32.3°C',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const CuteCloudMascot(size: 122),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Divider(
                          color: AppColors.borderSoft.withValues(alpha: 0.7),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text.rich(
                              TextSpan(
                                text: 'Terasa seperti ',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: AppColors.textSecondary,
                                ),
                                children: [
                                  TextSpan(
                                    text: '30.1°C',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Peluang Hujan 88%',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Prakiraan 24 Jam
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Prakiraan 24 Jam',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'WIB',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 126,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: DummyWeatherData.hourly.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final item = DummyWeatherData.hourly[index];
                        final active = index == _selectedHourIndex;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedHourIndex = index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            width: 82,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: active
                                  ? AppColors.primaryBlue
                                  : AppColors.surfaceWhite,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: active
                                    ? AppColors.primaryBlue
                                    : AppColors.borderSoft.withValues(
                                        alpha: 0.7,
                                      ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      (active
                                              ? AppColors.primaryBlue
                                              : const Color(0xFF0F172A))
                                          .withValues(
                                            alpha: active ? 0.24 : 0.04,
                                          ),
                                  blurRadius: 14,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item.time,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: active
                                        ? Colors.white
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                Icon(
                                  conditionIcon(item.condition),
                                  size: 28,
                                  color: active
                                      ? Colors.white
                                      : _inactiveConditionColor(item.condition),
                                ),
                                Text(
                                  '${item.temp.toStringAsFixed(1)}°',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: active
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Detail Kondisi (Grid 2x2)
                  const Text(
                    'Detail Kondisi',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: isCompact ? 1 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: isCompact ? 3.2 : 1.85,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _ConditionTile(
                        compact: isCompact,
                        title: 'Kelembaban',
                        value: '80%',
                        subtitle: 'Udara lembap',
                        icon: Icons.water_drop_outlined,
                        iconBg: const Color(0xFFE0E7FF),
                        iconColor: AppColors.primaryBlue,
                      ),
                      _ConditionTile(
                        compact: isCompact,
                        title: 'Curah Hujan',
                        value: '23.4 mm',
                        subtitle: 'Intensitas lebat',
                        icon: Icons.thunderstorm_outlined,
                        iconBg: const Color(0xFFEDE9FE),
                        iconColor: AppColors.accentPurple,
                      ),
                      _ConditionTile(
                        compact: isCompact,
                        title: 'Angin',
                        value: '9.0 km/h',
                        subtitle: 'Arah Barat Daya',
                        icon: Icons.air_rounded,
                        iconBg: const Color(0xFFE0F2FE),
                        iconColor: const Color(0xFF0284C7),
                      ),
                      _ConditionTile(
                        compact: isCompact,
                        title: 'Tekanan',
                        value: '1008.0',
                        unit: ' hPa',
                        subtitle: 'Cenderung stabil',
                        icon: Icons.speed_rounded,
                        iconBg: const Color(0xFFFEF3C7),
                        iconColor: AppColors.accentAmber,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Color _inactiveConditionColor(WeatherConditionType type) {
    switch (type) {
      case WeatherConditionType.heavyRain:
        return AppColors.primaryBlue;
      case WeatherConditionType.storm:
        return AppColors.accentAmber;
      case WeatherConditionType.lightRain:
        return const Color(0xFF64748B);
      case WeatherConditionType.cloudy:
        return const Color(0xFF94A3B8);
      case WeatherConditionType.sunny:
        return AppColors.accentAmber;
    }
  }
}

class _ConditionTile extends StatelessWidget {
  final bool compact;
  final String title;
  final String value;
  final String? unit;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const _ConditionTile({
    required this.compact,
    required this.title,
    required this.value,
    this.unit,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final iconWidget = Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
      child: Icon(icon, size: 19, color: iconColor),
    );
    final titleText = Text(
      title,
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
    final valueText = Text.rich(
      TextSpan(
        text: value,
        style: const TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          letterSpacing: -0.5,
        ),
        children: [
          if (unit != null)
            TextSpan(
              text: unit,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    final subtitleText = Text(
      subtitle,
      style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
    );

    if (compact) {
      return SoftCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            iconWidget,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  titleText,
                  const SizedBox(height: 2),
                  valueText,
                  subtitleText,
                ],
              ),
            ),
          ],
        ),
      );
    }

    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [titleText, iconWidget],
          ),
          valueText,
          subtitleText,
        ],
      ),
    );
  }
}
