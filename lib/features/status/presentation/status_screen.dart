import 'package:flutter/cupertino.dart';

import '../../../core/theme/app_colors.dart';
import '../data/status_mock_data.dart';
import 'status_detail_screen.dart';
import 'widgets/status_search_bar.dart';
import 'widgets/status_server_card.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Status'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {},
          child: const Icon(
            CupertinoIcons.bolt,
            size: 20,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusSearchBar(),
              const SizedBox(height: 18),
              ...StatusMockData.cards.map(
                (card) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      Navigator.of(context, rootNavigator: true).push(
                        CupertinoPageRoute<void>(
                          builder: (_) => StatusDetailScreen(model: card),
                        ),
                      );
                    },
                    child: StatusServerCard(model: card),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
