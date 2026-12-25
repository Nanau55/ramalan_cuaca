import 'package:flutter/material.dart';

import '../models/weather_models.dart';

class DummyWeatherData {
  static const location = 'Surakarta, ID';

  static const hourly = [
    HourlyForecast(
      time: '00:00',
      temp: 23.8,
      condition: WeatherConditionType.cloudy,
    ),
    HourlyForecast(
      time: '03:00',
      temp: 23.3,
      condition: WeatherConditionType.cloudy,
    ),
    HourlyForecast(
      time: '06:00',
      temp: 24.2,
      condition: WeatherConditionType.sunny,
    ),
    HourlyForecast(
      time: '09:00',
      temp: 29.6,
      condition: WeatherConditionType.sunny,
    ),
    HourlyForecast(
      time: '12:00',
      temp: 27.8,
      condition: WeatherConditionType.heavyRain,
    ),
    HourlyForecast(
      time: '15:00',
      temp: 26.5,
      condition: WeatherConditionType.storm,
    ),
    HourlyForecast(
      time: '18:00',
      temp: 24.9,
      condition: WeatherConditionType.lightRain,
    ),
    HourlyForecast(
      time: '21:00',
      temp: 24.0,
      condition: WeatherConditionType.cloudy,
    ),
  ];

  static const daily = [
    DailyForecast(
      dayLabel: 'Selasa, 2 Jan',
      condition: WeatherConditionType.heavyRain,
      conditionLabel: 'Hujan Lebat',
      minTemp: 23.0,
      maxTemp: 31.2,
      cloudCover: 86,
    ),
    DailyForecast(
      dayLabel: 'Rabu, 3 Jan',
      condition: WeatherConditionType.lightRain,
      conditionLabel: 'Hujan Ringan',
      minTemp: 23.4,
      maxTemp: 31.8,
      cloudCover: 72,
    ),
    DailyForecast(
      dayLabel: 'Kamis, 4 Jan',
      condition: WeatherConditionType.cloudy,
      conditionLabel: 'Berawan',
      minTemp: 24.1,
      maxTemp: 32.6,
      cloudCover: 54,
    ),
    DailyForecast(
      dayLabel: 'Jumat, 5 Jan',
      condition: WeatherConditionType.sunny,
      conditionLabel: 'Cerah',
      minTemp: 24.6,
      maxTemp: 33.4,
      cloudCover: 22,
    ),
    DailyForecast(
      dayLabel: 'Sabtu, 6 Jan',
      condition: WeatherConditionType.lightRain,
      conditionLabel: 'Hujan Ringan',
      minTemp: 23.5,
      maxTemp: 30.9,
      cloudCover: 64,
    ),
  ];

  static const wetSeasonPoints = [
    MonthlyClimatePoint(month: 'Okt', temp: 26.8, rainfallNormalized: 0.56),
    MonthlyClimatePoint(month: 'Nov', temp: 27.6, rainfallNormalized: 0.72),
    MonthlyClimatePoint(month: 'Des', temp: 26.5, rainfallNormalized: 0.88),
    MonthlyClimatePoint(month: 'Jan', temp: 27.7, rainfallNormalized: 0.80),
    MonthlyClimatePoint(month: 'Feb', temp: 26.9, rainfallNormalized: 0.76),
    MonthlyClimatePoint(month: 'Mar', temp: 28.0, rainfallNormalized: 0.90),
  ];

  static const drySeasonPoints = [
    MonthlyClimatePoint(month: 'Apr', temp: 28.6, rainfallNormalized: 0.42),
    MonthlyClimatePoint(month: 'Mei', temp: 29.0, rainfallNormalized: 0.25),
    MonthlyClimatePoint(month: 'Jun', temp: 28.4, rainfallNormalized: 0.14),
    MonthlyClimatePoint(month: 'Jul', temp: 27.9, rainfallNormalized: 0.08),
    MonthlyClimatePoint(month: 'Agu', temp: 28.7, rainfallNormalized: 0.06),
    MonthlyClimatePoint(month: 'Sep', temp: 29.5, rainfallNormalized: 0.16),
  ];

  static const logs = [
    WeatherLogEntry(
      date: '2024-01-01',
      condition: 'Hujan Lebat',
      nextForecast: 'Hujan Lebat',
      badgeBg: Color(0xFFE0E7FF),
      badgeText: Color(0xFF4338CA),
    ),
    WeatherLogEntry(
      date: '2023-12-31',
      condition: 'Hujan Ringan',
      nextForecast: 'Hujan Lebat',
      badgeBg: Color(0xFFE0E7FF),
      badgeText: Color(0xFF4338CA),
    ),
    WeatherLogEntry(
      date: '2023-12-30',
      condition: 'Hujan Lebat',
      nextForecast: 'Hujan Ringan',
      badgeBg: Color(0xFFDBEAFE),
      badgeText: Color(0xFF1D4ED8),
    ),
    WeatherLogEntry(
      date: '2023-12-29',
      condition: 'Cerah',
      nextForecast: 'Cerah',
      badgeBg: Color(0xFFFEF3C7),
      badgeText: Color(0xFFB45309),
    ),
    WeatherLogEntry(
      date: '2023-12-28',
      condition: 'Hujan Ringan',
      nextForecast: 'Berawan',
      badgeBg: Color(0xFFE0F2FE),
      badgeText: Color(0xFF0369A1),
    ),
  ];

  static const initialMessages = [
    ChatMessage(text: 'Apakah besok aman untuk lari pagi jam 6?', isUser: true),
    ChatMessage(
      text: 'Besok pagi (2024-01-02) pukul 06:00–07:30 WIB kondisi cukup bersahabat dan sejuk. Hujan lebat baru diprediksi turun menjelang siang.',
      isUser: false,
      tempBadge: '25.4°C',
      rainBadge: 'Pagi 22%',
      windBadge: '9.0 km/h',
    ),
  ];

  static const quickPrompts = [
    'Bawa payung hari ini?',
    'Waktu terbaik jemur?',
    'Tren hujan minggu ini',
  ];
}