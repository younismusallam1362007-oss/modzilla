import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/locale_provider.dart';
import 'events_screen.dart';
import 'live_streams_screen.dart';
import 'ai_store_screen.dart';
import 'garage_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final List<Widget> _screens = const [
    EventsScreen(),
    LiveStreamsScreen(),
    AiStoreScreen(),
    GarageScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.local_fire_department, color: Color(0xFFFF5722)),
            SizedBox(width: 8),
            Text('MODZILLA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.public, color: Color(0xFF00E5FF)),
            tooltip: lp.t('تغيير الدولة والعملة', 'Change Country & Currency'),
            onSelected: (code) => lp.setCountry(code),
            itemBuilder: (_) => LocaleProvider.supportedCountries
                .map((c) => PopupMenuItem(
                      value: c.code,
                      child: Text('${lp.isArabic ? c.nameAr : c.nameEn} (${c.currencyCode})'),
                    ))
                .toList(),
          ),
        ],
      ),
      body: _screens[_index],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF171A23),
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.flag_outlined),
            selectedIcon: const Icon(Icons.flag, color: Color(0xFFFF5722)),
            label: lp.t('السباقات', 'Races'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.live_tv_outlined),
            selectedIcon: const Icon(Icons.live_tv, color: Color(0xFFFF5722)),
            label: lp.t('البث المباشر', 'Live'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_awesome_outlined),
            selectedIcon: const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
            label: lp.t('متجر AI', 'AI Store'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.directions_car_outlined),
            selectedIcon: const Icon(Icons.directions_car, color: Color(0xFFFF5722)),
            label: lp.t('كراجي', 'Garage'),
          ),
        ],
      ),
    );
  }
}
