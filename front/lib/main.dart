import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'screens/accueil_screen.dart';
import 'providers/favoris_provider.dart';
void main() {
    runApp(
    ChangeNotifierProvider(
      create: (context) => FavorisProvider(),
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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0), // change it to your color
        ),
      ),
      home: const AccueilScreen(),
    );
  }
}