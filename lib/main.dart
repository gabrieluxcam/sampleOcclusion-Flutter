import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/login_screen.dart';
import 'screens/main_app.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  FlutterUxcam.optIntoSchematicRecordings();
  FlutterUxConfig config = FlutterUxConfig(
    userAppKey: dotenv.env['UXCAM_APP_KEY'] ?? '',
    enableAutomaticScreenNameTagging: false,
    enableIntegrationLogging: true,
  );
  FlutterUxcam.startWithConfiguration(config);
  
  // Tag initial screen immediately
  FlutterUxcam.tagScreenName("Login Screen");
  
  runApp(const CryptoCardApp());
}

class UXCamRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  void _tagScreen(String screenName) {
    FlutterUxcam.tagScreenName(screenName);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (route.settings.name == '/login') {
      _tagScreen("Login Screen");
    } else if (route.settings.name == '/main') {
      // Don't tag here - let MainApp handle initial tab tagging to avoid race condition
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute?.settings.name == '/login') {
      _tagScreen("Login Screen");
    } else if (newRoute?.settings.name == '/main') {
      // Don't tag here - let MainApp handle initial tab tagging to avoid race condition
    }
  }
}

class CryptoCardApp extends StatelessWidget {
  const CryptoCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CryptoCard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFF1A1A2E),
        scaffoldBackgroundColor: const Color(0xFF0F3460),
        cardColor: const Color(0xFF1A1A2E),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00D4FF),
          secondary: Color(0xFF00B4D8),
          surface: Color(0xFF1A1A2E),
          background: Color(0xFF0F3460),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
          onBackground: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A2E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00D4FF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      navigatorObservers: [UXCamRouteObserver()],
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/main': (context) => const MainApp(),
      },
    );
  }
}
