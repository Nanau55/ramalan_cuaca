import 'package:flutter/material.dart';

import '../models/weather_models.dart';
import '../theme/app_theme.dart';

class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final List<Color>? gradientColors;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: gradientColors != null
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: const [Color(0xFFD9E9FF), Color(0xFFBBD6FF)],
              )
            : null,
        color: gradientColors == null ? const Color(0xFFF7FAFF) : null,
        border: Border.all(color: AppColors.borderSoft),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E3A8A).withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class LocationPill extends StatelessWidget {
  final String location;

  const LocationPill({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.borderSoft),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, size: 15, color: AppColors.primaryBlue),
          const SizedBox(width: 6),
          Text(
            location,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

IconData conditionIcon(WeatherConditionType type) {
  switch (type) {
    case WeatherConditionType.heavyRain:
      return Icons.thunderstorm_rounded;
    case WeatherConditionType.lightRain:
      return Icons.grain_rounded;
    case WeatherConditionType.storm:
      return Icons.bolt_rounded;
    case WeatherConditionType.cloudy:
      return Icons.cloud_rounded;
    case WeatherConditionType.sunny:
      return Icons.wb_sunny_rounded;
  }
}