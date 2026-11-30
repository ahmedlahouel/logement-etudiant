import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/favoris_provider.dart';
import 'screens/accueil_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavorisProvider()..charger(),
      child: const LogementApp(),
    ),
  );
}

class LogementApp extends StatelessWidget {
  const LogementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Logement Étudiant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const AccueilScreen(),
    );
  }
}
