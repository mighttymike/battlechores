import "package:google_fonts/google_fonts.dart";
import "package:material_ui/material_ui.dart";

class BattleColors {
  static const Color primary = Color(0xFF185CE6);
  static const Color secondary = Color(0xFFFFFFFF);
  static const Color accent = Color(0xFFFF803F);
}

final theme = ThemeData(
  scaffoldBackgroundColor: const Color(0xFF142D44),
  fontFamily: GoogleFonts.barlowCondensed().fontFamily,
  textTheme: const TextTheme(
    titleMedium: TextStyle(
      fontSize: 36,
      color: BattleColors.secondary,
      fontWeight: FontWeight.w900,
    ),
  ),
);
