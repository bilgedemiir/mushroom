import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/predict_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/photo_tips_screen.dart';

void main() => runApp(const MushroomApp());

class MushroomApp extends StatelessWidget {
  const MushroomApp({super.key});

  @override
  Widget build(BuildContext context) {
    const pastelBlue = Color(0xFF6B9EC8);
    const dustyPink = Color(0xFFE5A9B8);
    const pastelYellow = Color(0xFFF6E299);
    const softPinkishPastelBlue = Color(0xFFE8EAF6);

    return MaterialApp(
      title: 'Mushroom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: softPinkishPastelBlue,
        colorScheme: ColorScheme.light(
          primary: pastelBlue,
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFDCEBFA),
          onPrimaryContainer: const Color(0xFF1F3B54),
          secondary: dustyPink,
          onSecondary: const Color(0xFF4A2530),
          secondaryContainer: const Color(0xFFFBE7EC),
          onSecondaryContainer: const Color(0xFF4A2530),
          tertiary: pastelYellow,
          tertiaryContainer: const Color(0xFFFFF6D6),
          onTertiaryContainer: const Color(0xFF4D3E10),
          surface: softPinkishPastelBlue,
          onSurface: const Color(0xFF23272E),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: softPinkishPastelBlue,
          foregroundColor: Color(0xFF23272E),
          elevation: 0,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _guideTargetIndex = 0;
  int _guideTriggerCount = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openGuideForGenus(int index) {
    setState(() {
      _guideTargetIndex = index;
      _guideTriggerCount++;
    });
    _tabController.animateTo(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/icons/logo_mushroom.webp',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Mushroom',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          labelPadding: EdgeInsets.zero,
          labelColor: const Color(0xFF39678F),
          unselectedLabelColor: const Color(0xFF4A505C),
          labelStyle:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          unselectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.w500, fontSize: 13.5),
          indicatorColor: const Color(0xFF9C7BB8),
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Ana Sayfa'),
            Tab(text: 'Tanıma'),
            Tab(text: 'Rehber'),
            Tab(text: 'Kılavuz'),
          ],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            HomeScreen(
              tabController: _tabController,
              onSelectGenus: _openGuideForGenus,
            ),
            const PredictScreen(),
            GuideScreen(
              initialIndex: _guideTargetIndex,
              jumpTrigger: _guideTriggerCount,
            ),
            const PhotoTipsScreen(),
          ],
        ),
      ),
    );
  }
}