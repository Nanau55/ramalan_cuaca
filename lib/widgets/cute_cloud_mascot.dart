import 'package:flutter/material.dart';

class CuteCloudMascot extends StatefulWidget {
  final double size;
  final bool showSun;
  final bool showLightning;

  const CuteCloudMascot({
    super.key,
    this.size = 120,
    this.showSun = false,
    this.showLightning = false,
  });

  @override
  State<CuteCloudMascot> createState() => _CuteCloudMascotState();
}

class _CuteCloudMascotState extends State<CuteCloudMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );
  bool _bounce = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _float.stop();
    } else if (!_float.isAnimating) {
      _float.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _bounce = true),
      child: AnimatedScale(
        scale: _bounce ? 1.18 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        onEnd: () {
          if (_bounce) setState(() => _bounce = false);
        },
        child: AnimatedBuilder(
          animation: _float,
          builder: (_, child) => Transform.translate(
            offset: Offset(0, -6 * Curves.easeInOut.transform(_float.value)),
            child: child,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size * 0.88,
            child: CustomPaint(
              painter: _CloudMascotPainter(
                showSun: widget.showSun,
                showLightning: widget.showLightning,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CloudMascotPainter extends CustomPainter {
  final bool showSun;
  final bool showLightning;

  _CloudMascotPainter({required this.showSun, required this.showLightning});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Halo lembut di belakang awan
    final haloPaint = Paint()
      ..color = const Color(0xFFE0E7FF).withValues(alpha: 0.55);
    canvas.drawCircle(Offset(w * 0.56, h * 0.44), w * 0.36, haloPaint);

    // Matahari kecil di belakang (untuk splash screen)
    if (showSun) {
      final sunHalo = Paint()
        ..color = const Color(0xFFFEF3C7).withValues(alpha: 0.85);
      canvas.drawCircle(Offset(w * 0.72, h * 0.27), w * 0.17, sunHalo);
      final sunPaint = Paint()..color = const Color(0xFFF59E0B);
      canvas.drawCircle(Offset(w * 0.72, h * 0.27), w * 0.115, sunPaint);
    }

    // Badan awan
    final cloudPaint = Paint()..color = Colors.white;
    final shadowPaint = Paint()
      ..color = const Color(0xFF0F172A).withValues(alpha: 0.06)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final cloudPath = Path()
      ..moveTo(w * 0.24, h * 0.65)
      ..arcToPoint(
        Offset(w * 0.24, h * 0.36),
        radius: Radius.circular(w * 0.15),
        clockwise: true,
      )
      ..arcToPoint(
        Offset(w * 0.54, h * 0.24),
        radius: Radius.circular(w * 0.20),
        clockwise: true,
      )
      ..arcToPoint(
        Offset(w * 0.82, h * 0.46),
        radius: Radius.circular(w * 0.18),
        clockwise: true,
      )
      ..arcToPoint(
        Offset(w * 0.76, h * 0.65),
        radius: Radius.circular(w * 0.12),
        clockwise: true,
      )
      ..close();

    canvas.drawPath(cloudPath.shift(const Offset(0, 4)), shadowPaint);
    canvas.drawPath(cloudPath, cloudPaint);

    // Wajah lucu
    final eyePaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawCircle(Offset(w * 0.43, h * 0.48), w * 0.032, eyePaint);
    canvas.drawCircle(Offset(w * 0.61, h * 0.48), w * 0.032, eyePaint);

    final blushPaint = Paint()..color = const Color(0xFFFDA4AF);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.37, h * 0.53),
        width: w * 0.075,
        height: w * 0.04,
      ),
      blushPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.67, h * 0.53),
        width: w * 0.075,
        height: w * 0.04,
      ),
      blushPaint,
    );

    final smilePaint = Paint()
      ..color = const Color(0xFF1E293B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.028
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.52, h * 0.52),
        width: w * 0.11,
        height: w * 0.08,
      ),
      0.15 * 3.14,
      0.7 * 3.14,
      false,
      smilePaint,
    );

    // Tetesan hujan
    void drawDrop(double cx, double cy, Color color) {
      final dropPath = Path()
        ..moveTo(cx, cy - h * 0.065)
        ..quadraticBezierTo(cx + w * 0.055, cy + h * 0.02, cx, cy + h * 0.055)
        ..quadraticBezierTo(cx - w * 0.055, cy + h * 0.02, cx, cy - h * 0.065)
        ..close();
      canvas.drawPath(dropPath, Paint()..color = color);
    }

    drawDrop(w * 0.30, h * 0.80, const Color(0xFF3B82F6));
    drawDrop(w * 0.50, h * 0.83, const Color(0xFF4F46E5));
    drawDrop(w * 0.69, h * 0.79, const Color(0xFF2563EB));

    // Petir opsional (untuk halaman Forecast)
    if (showLightning) {
      final boltPath = Path()
        ..moveTo(w * 0.61, h * 0.72)
        ..lineTo(w * 0.54, h * 0.85)
        ..lineTo(w * 0.60, h * 0.85)
        ..lineTo(w * 0.56, h * 0.97)
        ..lineTo(w * 0.68, h * 0.82)
        ..lineTo(w * 0.62, h * 0.82)
        ..close();
      canvas.drawPath(boltPath, Paint()..color = const Color(0xFFF59E0B));
    }
  }

  @override
  bool shouldRepaint(covariant _CloudMascotPainter oldDelegate) =>
      oldDelegate.showSun != showSun ||
      oldDelegate.showLightning != showLightning;
}