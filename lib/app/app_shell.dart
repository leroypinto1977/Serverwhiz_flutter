import 'package:flutter/cupertino.dart';

import '../core/models/app_tab.dart';
import '../core/theme/app_colors.dart';
import '../features/pods/presentation/pods_screen.dart';
import '../features/servers/presentation/servers_screen.dart';
import '../features/snippets/presentation/snippets_screen.dart';
import '../features/status/presentation/status_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: AppColors.panel.withOpacity(0.94),
        border: Border(
          top: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        activeColor: AppColors.accent,
        inactiveColor: AppColors.textSecondary,
        iconSize: 22,
        items: AppTab.values
            .map(
              (tab) => BottomNavigationBarItem(
                icon: Icon(tab.icon),
                activeIcon: Icon(tab.selectedIcon),
                label: tab.label,
              ),
            )
            .toList(),
      ),
      tabBuilder: (context, index) {
        final tab = AppTab.values[index];
        return CupertinoTabView(
          builder: (_) => switch (tab) {
            AppTab.status => const StatusScreen(),
            AppTab.pods => const PodsScreen(),
            AppTab.snippets => const SnippetsScreen(),
            AppTab.servers => const ServersScreen(),
          },
        );
      },
    );
  }
}
