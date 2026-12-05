import "dart:math";

import "package:battlechores/src/theme.dart";
import "package:flutter/scheduler.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

class StarryBackground extends HookConsumerWidget {
  const StarryBackground({
    super.key,
    this.child,
    this.shootingStarCount = 6,
  });

  final Widget? child;
  final int shootingStarCount;

  static const List<Color> _palette = [
    BattleColors.primary,
    BattleColors.secondary,
    BattleColors.accent,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final elapsedSeconds = useValueNotifier<double>(0.0);

    useEffect(() {
      final ticker = Ticker((elapsed) {
        elapsedSeconds.value = elapsed.inMicroseconds / 1000000.0;
      });
      ticker.start();
      return ticker.dispose;
    }, [elapsedSeconds]);

    final starSlots = useMemoized(() {
      final random = Random(99);
      return List.generate(
        shootingStarCount,
        (index) => _StarSlot(
          slotIndex: index,

          cycleDuration: 3.5 + random.nextDouble() * 3.0,

          initialOffset: (index / shootingStarCount) * 4.0 + random.nextDouble(),
        ),
      );
    }, [shootingStarCount]);

    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: ValueListenableBuilder<double>(
        valueListenable: elapsedSeconds,
        builder: (context, seconds, child) => CustomPaint(
          painter: _ShootingStarPainter(
            elapsedSeconds: seconds,
            starSlots: starSlots,
            palette: _palette,
          ),
          child: child,
        ),
        child: child ?? const SizedBox.expand(),
      ),
    );
  }
}

class _StarSlot {
  const _StarSlot({
    required this.slotIndex,
    required this.cycleDuration,
    required this.initialOffset,
  });

  final int slotIndex;
  final double cycleDuration;
  final double initialOffset;
}

class _ShootingStarPainter extends CustomPainter {
  const _ShootingStarPainter({
    required this.elapsedSeconds,
    required this.starSlots,
    required this.palette,
  });

  final double elapsedSeconds;
  final List<_StarSlot> starSlots;
  final List<Color> palette;

  @override
  void paint(Canvas canvas, Size size) {
    for (final slot in starSlots) {
      final adjustedTime = elapsedSeconds + slot.initialOffset;

      final cycle = (adjustedTime / slot.cycleDuration).floor();

      final cycleProgress = (adjustedTime % slot.cycleDuration) / slot.cycleDuration;

      const activeWindow = 0.40;
      if (cycleProgress > activeWindow) continue;

      final seed = (slot.slotIndex + 1) * 10007 + cycle * 7919;
      final random = Random(seed);

      final fallLeft = random.nextBool();
      final angle = fallLeft ? 2.18 + random.nextDouble() * 0.44 : 0.52 + random.nextDouble() * 0.44;

      final startXFactor = fallLeft ? 0.25 + random.nextDouble() * 0.90 : -0.15 + random.nextDouble() * 0.90;
      final startYFactor = -0.05 + random.nextDouble() * 0.95;

      final length = 70.0 + random.nextDouble() * 65.0;
      final headSize = random.nextBool() ? 18.0 : 16.0;
      final color = palette[(slot.slotIndex + cycle) % palette.length];

      final dirX = cos(angle);
      final dirY = sin(angle);

      final flightProgress = cycleProgress / activeWindow;
      final opacity = sin(flightProgress * pi).clamp(0.0, 1.0);
      final travelDistance = size.longestSide * 0.65 * flightProgress;

      final headX = (size.width * startXFactor) + dirX * travelDistance;
      final headY = (size.height * startYFactor) + dirY * travelDistance;
      final head = Offset(headX, headY);

      final tail = Offset(
        headX - dirX * length,
        headY - dirY * length,
      );

      final tailPaint = Paint()
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(
          begin: Alignment(dirX, dirY),
          end: Alignment(-dirX, -dirY),
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromPoints(head, tail));

      canvas.drawLine(head, tail, tailPaint);

      final headPaint = Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      canvas.drawPath(
        _createFivePointStar(headX, headY, headSize / 2),
        headPaint,
      );
    }
  }

  Path _createFivePointStar(double centerX, double centerY, double outerRadius) {
    final path = Path();
    final innerRadius = outerRadius * 0.4;
    const points = 5;
    const angleStep = pi / points;
    var currentAngle = -pi / 2;

    for (var i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = centerX + cos(currentAngle) * radius;
      final y = centerY + sin(currentAngle) * radius;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      currentAngle += angleStep;
    }

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _ShootingStarPainter oldDelegate) => oldDelegate.elapsedSeconds != elapsedSeconds;
}
