import 'package:flutter/material.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';
import 'dashboard_screen.dart';
import 'passphrase_screen.dart';
import 'portfolio_screen.dart';
import 'settings_screen.dart';
import '../utils/uxcam_debug_logger.dart';

// Create a global screen tagger to avoid the IndexedStack issue
class ScreenTagger {
  static void tagScreen(String screenName, {int? tabIndex}) {
    FlutterUxcam.tagScreenName(screenName);
    if (tabIndex != null) {
      UXCamDebugLogger.logTabNavigation(screenName, tabIndex);
    } else {
      UXCamDebugLogger.logScreenNavigation(screenName);
    }
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  final List<String> _screenNames = [
    'Dashboard Tab',
    'Security Tab', 
    'Portfolio Tab',
    'Settings Tab',
  ];

  @override
  void initState() {
    super.initState();
    UXCamDebugLogger.logEvent('TAB_INIT', 'MainApp initialized with tabs', data: {
      'Initial Tab': _screenNames[_currentIndex],
      'Total Tabs': _screenNames.length,
    });
    
    // Tag initial tab after route observer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScreenTagger.tagScreen(_screenNames[_currentIndex], tabIndex: _currentIndex);
    });
  }

  void _onTabTapped(int index) {
    if (_currentIndex != index) {  // Only tag if actually changing tabs
      final previousTab = _screenNames[_currentIndex];
      final newTab = _screenNames[index];
      
      UXCamDebugLogger.logEvent('TAB_CHANGE', 'User switched tabs', data: {
        'From': '$previousTab (Index: $_currentIndex)',
        'To': '$newTab (Index: $index)',
      });
      
      setState(() {
        _currentIndex = index;
      });
      ScreenTagger.tagScreen(_screenNames[index], tabIndex: index);
      
      // Special logging for Security tab
      if (index == 1) { // Security tab index
        UXCamDebugLogger.logSecurityEvent('Security tab accessed', details: 'User entered passphrase screen');
      }
    }
  }

  Widget _getCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const PassphraseScreen();
      case 2:
        return const PortfolioScreen();
      case 3:
        return const SettingsScreen();
      default:
        return const DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getCurrentScreen(),  // Use single screen instead of IndexedStack
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF1A1A2E),
          selectedItemColor: const Color(0xFF00D4FF),
          unselectedItemColor: Colors.white54,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.security),
              label: 'Security',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet),
              label: 'Portfolio',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
