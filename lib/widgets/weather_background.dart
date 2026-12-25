import 'dart:math';

import 'package:flutter/material.dart';

import '../models/weather_models.dart';

/// Latar bergerak: awan, hujan, dan petir sesuai kondisi cuaca.
class WeatherBackground extends StatefulWidget {
  final WeatherConditionType condition;
  final Widget child;

  const WeatherBackground({
    super.key,
    required this.condition,
    required this.child,
  });

  @override
  State<WeatherBackground> createState() => _WeatherBackgroundState();
}

class _WeatherBackgroundState extends State<WeatherBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _anim.stop();
    } else if (!_anim.isAnimating) {
      _anim.repeat();
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = switch (widget.condition) {
      WeatherConditionType.storm => const [Color(0xFF141B2E), Color(0xFF3D4A66)],
      WeatherConditionType.heavyRain => const [Color(0xFF2B3A55), Color(0xFF64748F)],
      WeatherConditionType.lightRain => const [Color(0xFF3F5B80), Color(0xFF7D93B2)],
      WeatherConditionType.cloudy => const [Color(0xFF3D669B), Color(0xFF7FA0C8)],
      WeatherConditionType.sunny => const [Color(0xFF0B63C9), Color(0xFF5BA8F0)],
    };

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _SkyPainter(_anim, widget.condition),
              ),
            ),
          ),
          Positioned.fill(child: widget.child),
        ],
      ),
    );
  }
}

class _SkyPainter extends CustomPainter {
  final Animation<double> anim;
  final WeatherConditionType condition;

  _SkyPainter(this.anim, this.condition) : super(repaint: anim);

  @override
  void paint(Canvas canvas, Size size) {
    final t = anim.value;
    final random = Random(7);

    if (condition == WeatherConditionType.sunny) {
      final center = Offset(size.width * 0.82, 90);
      for (final r in [120.0, 80.0, 45.0]) {
        canvas.drawCircle(
          center,
          r + 6 * sin(t * 2 * pi),
          Paint()..color = const Color(0xFFFFD66B).withValues(alpha: r == 45 ? 0.95 : 0.18),
        );
      }
    } else {
      // Awan bergeser pelan
      final cloud = Paint()
        ..color = Colors.white.withValues(alpha: 0.13)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 28);
      final span = size.width + 300;
      for (var i = 0; i < 14; i++) {
        final x = (random.nextDouble() * span + t * span) % span - 150;
        final y = 30 + random.nextDouble() * 240;
        canvas.drawCircle(Offset(x, y), 45 + random.nextDouble() * 55, cloud);
      }
    }

    final drops = switch (condition) {
      WeatherConditionType.storm => 220,
      WeatherConditionType.heavyRain => 180,
      WeatherConditionType.lightRain => 60,
      _ => 0,
    };
    final rain = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 1.3;
    for (var i = 0; i < drops; i++) {
      final x = random.nextDouble() * size.width;
      final speed = 8 + random.nextInt(6); // bulat agar loop mulus
      final y = (random.nextDouble() + t * speed) % 1 * size.height;
      canvas.drawLine(Offset(x, y), Offset(x - 3, y + 18), rain);
    }

    // Petir: dua kilatan singkat tiap siklus
    if (condition == WeatherConditionType.storm &&
        ((t > 0.20 && t < 0.22) || (t > 0.68 && t < 0.69))) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = Colors.white.withValues(alpha: 0.25),
      );
      var p = Offset(size.width * (t < 0.5 ? 0.25 : 0.72), 60);
      final bolt = Path()..moveTo(p.dx, p.dy);
      for (var i = 0; i < 6; i++) {
        p += Offset(i.isEven ? -22 : 14, 42);
        bolt.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        bolt,
        Paint()
          ..color = const Color(0xFFFFF3B0)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4,
      );
    }
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.condition != condition;
}