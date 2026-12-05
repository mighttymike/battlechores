import "package:battlechores/src/widgets/base_scaffold.dart";
import "package:battlechores/src/widgets/screen_icon.dart";
import "package:google_fonts/google_fonts.dart";
import "package:material_ui/material_ui.dart";

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BaseScaffold(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Column(
            spacing: 8,
            children: [
              const ScreenIcon(radius: 142),
              Text(
                "BattleChores",
                style: textTheme.titleMedium?.copyWith(
                  fontFamily: GoogleFonts.spaceGrotesk().fontFamily,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
