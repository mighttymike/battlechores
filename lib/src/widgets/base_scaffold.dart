import "package:battlechores/src/widgets/starry_background.dart";
import "package:material_ui/material_ui.dart";

class BaseScaffold extends StatelessWidget {
  const BaseScaffold({super.key, required this.children, this.mainAxisAlignment = MainAxisAlignment.start});

  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: StarryBackground(
      child: Column(
        mainAxisAlignment: mainAxisAlignment,
        children: children,
      ),
    ),
  );
}
