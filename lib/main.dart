import "package:battlechores/firebase_options.dart";
import "package:battlechores/src/router.dart";
import "package:battlechores/src/theme.dart";
import "package:firebase_core/firebase_core.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: BattleChoresApp()));
}

class BattleChoresApp extends StatelessWidget {
  const BattleChoresApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    routerConfig: routes,
    theme: theme,
  );
}
