import 'package:flutter/cupertino.dart';

import '../../../../core/theme/app_colors.dart';

class StatusSearchBar extends StatelessWidget {
  const StatusSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoSearchTextField(
      style: const TextStyle(color: AppColors.textPrimary),
      placeholderStyle: const TextStyle(color: AppColors.textMuted),
      itemColor: AppColors.textMuted,
      backgroundColor: const Color(0xFF2C2C2E),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
