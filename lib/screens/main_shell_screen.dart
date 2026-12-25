import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'assistant_screen.dart';
import 'forecast_screen.dart';
import 'insights_screen.dart';
import 'today_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  void _openAssistant() {
    Navigator.of(context)
        .push(MaterialPageRoute(
          builder: (_) => ColoredBox(
            color: AppColors.backgroundTop,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: const AssistantScreen(),
              ),
            ),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const TodayScreen(),
      ForecastScreen(onOpenAssistant: _openAssistant),
      const InsightsScreen(),
    ];

    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: SafeArea(
          top: _currentIndex != 0,
          bottom: false,
          child: Row(
            children: [
              if (wide)
                NavigationRail(
                  backgroundColor: AppColors.primaryBlue,
                  indicatorColor: Colors.white,
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (i) =>
                      setState(() => _currentIndex = i),
                  labelType: NavigationRailLabelType.all,
                  selectedIconTheme:
                      const IconThemeData(color: AppColors.primaryBlue),
                  unselectedIconTheme:
                      const IconThemeData(color: Colors.white),
                  selectedLabelTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelTextStyle:
                      const TextStyle(color: Colors.white),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.wb_sunny_outlined),
                      label: Text('Today'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.calendar_today_outlined),
                      label: Text('Forecast'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.bar_chart_rounded),
                      label: Text('Insights'),
                    ),
                  ],
                ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: _currentIndex == 0 ? double.infinity : 1120,
                    ),
                    child: IndexedStack(index: _currentIndex, children: pages),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: wide ? null : Container(
        decoration: BoxDecoration(
          color: AppColors.softBlueBg,
          border: Border(
            top: BorderSide(color: AppColors.borderSoft.withValues(alpha: 0.7)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                _NavItem(
                  label: 'Today',
                  icon: Icons.wb_sunny_outlined,
                  selected: _currentIndex == 0,
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavItem(
                  label: 'Forecast',
                  icon: Icons.calendar_today_outlined,
                  selected: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _NavItem(
                  label: 'Insights',
                  icon: Icons.bar_chart_rounded,
                  selected: _currentIndex == 2,
                  onTap: () => setState(() => _currentIndex = 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 21,
                color: selected ? AppColors.primaryBlue : AppColors.textMuted,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.primaryBlue : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}