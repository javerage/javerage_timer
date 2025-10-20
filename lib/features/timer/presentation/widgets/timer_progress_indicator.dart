import 'dart:math';

import 'package:flutter/material.dart';

class TimerProgressIndicator extends StatelessWidget {
  const TimerProgressIndicator({
    super.key,
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TimerProgressPainter(progress: progress),
      child: const SizedBox(
        width: 250,
        height: 250,
      ),
    );
  }
}

class _TimerProgressPainter extends CustomPainter {
  _TimerProgressPainter({
    required this.progress,
  });

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 15.0;

    // Background track
    final trackPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc
    final progressPaint = Paint()
      ..shader = const SweepGradient(
        colors: [
          Color(0xFF00F5A0),
          Color(0xFF00D9F5),
        ],
        startAngle: -pi / 2,
        endAngle: 3 * pi / 2,
        stops: [0.0, 1.0],
        transform: GradientRotation(-pi / 2),
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
