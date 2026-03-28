import 'package:flutter/cupertino.dart';

enum AppTab {
  status(
    label: 'Status',
    icon: CupertinoIcons.circle,
    selectedIcon: CupertinoIcons.circle_fill,
  ),
  pods(
    label: 'Pods',
    icon: CupertinoIcons.cube_box,
    selectedIcon: CupertinoIcons.cube_box_fill,
  ),
  snippets(
    label: 'Snippets',
    icon: CupertinoIcons.chevron_left_slash_chevron_right,
    selectedIcon: CupertinoIcons.chevron_left_slash_chevron_right,
  ),
  servers(
    label: 'Servers',
    icon: CupertinoIcons.device_desktop,
    selectedIcon: CupertinoIcons.device_desktop,
  );

  const AppTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
