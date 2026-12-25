import 'package:flutter/material.dart';

enum WeatherConditionType { heavyRain, lightRain, storm, cloudy, sunny }

class HourlyForecast {
  final String time;
  final double temp;
  final WeatherConditionType condition;
  final bool isSelected;

  const HourlyForecast({
    required this.time,
    required this.temp,
    required this.condition,
    this.isSelected = false,
  });
}

class DailyForecast {
  final String dayLabel;
  final WeatherConditionType condition;
  final String conditionLabel;
  final double minTemp;
  final double maxTemp;
  final int cloudCover;

  const DailyForecast({
    required this.dayLabel,
    required this.condition,
    required this.conditionLabel,
    required this.minTemp,
    required this.maxTemp,
    required this.cloudCover,
  });
}

class MonthlyClimatePoint {
  final String month;
  final double temp;
  final double rainfallNormalized; // 0.0 - 1.0 untuk tinggi bar

  const MonthlyClimatePoint({
    required this.month,
    required this.temp,
    required this.rainfallNormalized,
  });
}

class WeatherLogEntry {
  final String date;
  final String condition;
  final String nextForecast;
  final Color badgeBg;
  final Color badgeText;

  const WeatherLogEntry({
    required this.date,
    required this.condition,
    required this.nextForecast,
    required this.badgeBg,
    required this.badgeText,
  });
}

class ChatMessage {
  final String text;
  final bool isUser;
  final String? tempBadge;
  final String? rainBadge;
  final String? windBadge;

  const ChatMessage({
    required this.text,
    required this.isUser,
    this.tempBadge,
    this.rainBadge,
    this.windBadge,
  });
}
