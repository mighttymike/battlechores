import "dart:math";

import "package:battlechores/src/theme.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:material_ui/material_ui.dart";

class ScreenIcon extends StatelessWidget {
  const ScreenIcon({super.key, this.radius = 30});

  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: radius,
    height: radius,
    decoration: BoxDecoration(
      color: BattleColors.accent,
      shape: BoxShape.circle,
      border: Border.all(
        color: BattleColors.secondary,
        width: 3,
      ),
      boxShadow: const [
        BoxShadow(
          color: BattleColors.primary,
          spreadRadius: 2,
          offset: Offset(13, 0),
        ),
      ],
    ),
    child: Center(
      child: Transform.rotate(
        angle: 15 * pi / 180,
        child: FaIcon(
          size: radius / 2,
          FontAwesomeIcons.trophy,
          color: BattleColors.primary,
        ),
      ),
    ),
  );
}
