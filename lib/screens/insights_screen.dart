import 'package:flutter/material.dart';

import '../data/dummy_weather_data.dart';
import '../models/weather_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  bool _isWetSeason = true;
  String _selectedFilter = 'Semua';
  int _month = 0;

  static const _filters = ['Semua', 'Hujan Lebat', 'Hujan Ringan', 'Cerah'];

  @override
  Widget build(BuildContext context) {
    final points = _isWetSeason
        ? DummyWeatherData.wetSeasonPoints
        : DummyWeatherData.drySeasonPoints;

    final filteredLogs = _selectedFilter == 'Semua'
        ? DummyWeatherData.logs
        : DummyWeatherData.logs
              .where((e) => e.condition == _selectedFilter)
              .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      children: [
        const Text(
          'Dataset & Insights',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        const Text(
          DummyWeatherData.location,
          style: TextStyle(fontSize: 13.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),

        // Segmented Musim
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.softBlueBg,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            children: [
              _SeasonTab(
                label: 'Musim Hujan',
                selected: _isWetSeason,
                onTap: () => setState(() => _isWetSeason = true),
              ),
              _SeasonTab(
                label: 'Musim Kemarau',
                selected: !_isWetSeason,
                onTap: () => setState(() => _isWetSeason = false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Chart Card
        SoftCard(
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
                        const Text(
                          'Suhu & Curah Hujan',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _isWetSeason
                              ? 'Rata-rata 27.4°C • Total 1,842 mm'
                              : 'Rata-rata 28.7°C • Total 312 mm',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Row(
                    children: [
                      Icon(Icons.circle, size: 9, color: AppColors.accentAmber),
                      SizedBox(width: 4),
                      Text(
                        '°C',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.circle, size: 9, color: Color(0xFF3B82F6)),
                      SizedBox(width: 4),
                      Text(
                        'mm',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 175,
                child: LayoutBuilder(
                  builder: (context, box) => GestureDetector(
                    onTapDown: (d) => setState(
                      () => _month =
                          (d.localPosition.dx / box.maxWidth * points.length)
                              .floor()
                              .clamp(0, points.length - 1),
                    ),
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(_isWetSeason),
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      builder: (_, progress, __) => CustomPaint(
                        size: Size(box.maxWidth, 175),
                        painter: _ClimateChartPainter(
                          points: points,
                          progress: progress,
                          selected: _month,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${points[_month].month}: ${points[_month].temp}°C, '
                'intensitas hujan relatif '
                '${(points[_month].rainfallNormalized * 100).round()}%',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // Log Harian Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Log Harian',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              '${filteredLogs.length} ditampilkan',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Filter Chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final label = _filters[index];
              final selected = label == _selectedFilter;
              return ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => setState(() => _selectedFilter = label),
                selectedColor: AppColors.primaryBlue,
                backgroundColor: AppColors.surfaceWhite,
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                  side: BorderSide(
                    color: selected
                        ? AppColors.primaryBlue
                        : AppColors.borderSoft,
                  ),
                ),
                showCheckmark: false,
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Column Headers
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'tanggal',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'kondisi_cuaca',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'ramalan_besok',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),

        // Log Rows
        ...filteredLogs.map(
          (log) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SoftCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              borderRadius: BorderRadius.circular(18),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      log.date,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      log.condition,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: log.badgeBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          log.nextForecast,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: log.badgeText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SeasonTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SeasonTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AppColors.surfaceWhite : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.primaryBlue : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ClimateChartPainter extends CustomPainter {
  final List<MonthlyClimatePoint> points;

  final double progress;
  final int selected;

  _ClimateChartPainter({
    required this.points,
    required this.progress,
    required this.selected,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final chartHeight = size.height - 28;
    final stepX = size.width / points.length;

    // Garis grid putus-putus
    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1;
    for (final ratio in [0.15, 0.5, 0.85]) {
      final y = chartHeight * ratio;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Hitung koordinat bar & titik suhu
    final linePoints = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final p = points[i];
      final cx = stepX * (i + 0.5);

      // Bar curah hujan
      final barWidth = 22.0;
      final barHeight = (chartHeight - 16) * p.rainfallNormalized * progress;
      final barRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(
          cx - barWidth / 2,
          chartHeight - barHeight,
          barWidth,
          barHeight,
        ),
        topLeft: const Radius.circular(8),
        topRight: const Radius.circular(8),
      );
      canvas.drawRRect(
        barRect,
        Paint()
          ..color = i == selected
              ? const Color(0xFF3B82F6)
              : const Color(0xFFBFD7FF),
      );

      // Posisi garis suhu
      final tempNorm = ((p.temp - 25.0) / 5.5).clamp(0.15, 0.9);
      final ty = chartHeight * (1 - tempNorm);
      linePoints.add(Offset(cx, ty));

      // Label bulan
      final tp = TextPainter(
        text: TextSpan(
          text: p.month,
          style: const TextStyle(
            fontSize: 11.5,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(cx - tp.width / 2, chartHeight + 8));
    }

    // Garis suhu smooth
    if (linePoints.length > 1) {
      final linePath = Path()..moveTo(linePoints.first.dx, linePoints.first.dy);
      for (var i = 0; i < linePoints.length - 1; i++) {
        final p1 = linePoints[i];
        final p2 = linePoints[i + 1];
        final midX = (p1.dx + p2.dx) / 2;
        linePath.cubicTo(midX, p1.dy, midX, p2.dy, p2.dx, p2.dy);
      }

      canvas.drawPath(
        linePath,
        Paint()
          ..color = AppColors.accentAmber
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round,
      );

      for (final pt in linePoints) {
        canvas.drawCircle(pt, 5.2, Paint()..color = Colors.white);
        canvas.drawCircle(
          pt,
          5.2,
          Paint()
            ..color = AppColors.accentAmber
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.6,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ClimateChartPainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.progress != progress ||
      oldDelegate.selected != selected;
}