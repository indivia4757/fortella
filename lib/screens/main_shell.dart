import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'home_screen.dart';
import 'readings_screen.dart';
import 'my_reports_screen.dart';
import 'my_tab_screen.dart';

/// Observatory bottom-tab shell.
/// Four tabs: home · readings · history · you.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ReadingsScreen(),
    MyReportsScreen(),
    MyTabScreen(),
  ];

  void _onTap(int index) {
    if (_currentIndex != index) {
      HapticFeedback.selectionClick();
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.midnight,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _ObservatoryNavBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        items: [
          _NavItem(icon: Icons.nightlight_round, label: l10n.tabHome),
          _NavItem(icon: Icons.menu_book_rounded, label: l10n.tabReadings),
          _NavItem(icon: Icons.archive_outlined, label: l10n.tabMyReports),
          _NavItem(icon: Icons.person_outline, label: l10n.tabMy),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  _NavItem({required this.icon, required this.label});
}

class _ObservatoryNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_NavItem> items;

  const _ObservatoryNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.midnight,
        border: Border(top: BorderSide(color: AppColors.hair, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              final it = items[i];
              final on = currentIndex == i;
              return Expanded(
                child: _NavTab(
                  icon: it.icon,
                  label: it.label,
                  active: on,
                  onTap: () => onTap(i),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavTab({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.gold : AppColors.textTertiary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: AppColors.goldSoft,
        highlightColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // dot indicator
              Container(
                width: 4, height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active ? AppColors.gold : Colors.transparent,
                  boxShadow: active
                      ? [BoxShadow(color: AppColors.goldGlow, blurRadius: 6)]
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTypography.mono(size: 9, color: color, letterSpacing: 2.2),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
