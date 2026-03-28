import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show GridView, SliverGridDelegateWithFixedCrossAxisCount, showModalBottomSheet;

import '../../../core/theme/app_colors.dart';

class SnippetsScreen extends StatefulWidget {
  const SnippetsScreen({super.key});

  @override
  State<SnippetsScreen> createState() => _SnippetsScreenState();
}

class _SnippetsScreenState extends State<SnippetsScreen> {
  static const _snippets = [
    _SnippetItem(
      title: 'Restart',
      command: 'sudo restart nginx',
    ),
    _SnippetItem(
      title: 'pwd...',
      command: 'pwd',
    ),
    _SnippetItem(
      title: 'ifconfig',
      command: 'ifconfig',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Snippets'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoButton(
              padding: EdgeInsets.zero,
              minSize: 0,
              onPressed: _openExecuteScreen,
              child: const Icon(
                CupertinoIcons.clock,
                size: 20,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 16),
            CupertinoButton(
              padding: EdgeInsets.zero,
              minSize: 0,
              onPressed: _showAddSnippetSheet,
              child: const Icon(
                CupertinoIcons.add,
                size: 22,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CupertinoSearchTextField(
                style: const TextStyle(color: AppColors.textPrimary),
                placeholderStyle: const TextStyle(color: AppColors.textMuted),
                itemColor: AppColors.textMuted,
                backgroundColor: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(12),
              ),
              const SizedBox(height: 18),
              GridView.builder(
                itemCount: _snippets.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 114,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return _SnippetCard(item: _snippets[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddSnippetSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: AppColors.panelAlt,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => const _AddSnippetSheet(),
    );
  }

  void _openExecuteScreen() {
    Navigator.of(context, rootNavigator: true).push(
      CupertinoPageRoute<void>(
        builder: (_) => const _ExecuteScreen(),
      ),
    );
  }
}

class _SnippetCard extends StatelessWidget {
  const _SnippetCard({
    required this.item,
  });

  final _SnippetItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.panelStroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                minSize: 0,
                onPressed: () {},
                child: const Icon(
                  CupertinoIcons.ellipsis,
                  size: 16,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            item.command,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textMuted,
              height: 1.2,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              padding: const EdgeInsets.symmetric(vertical: 4),
              minSize: 0,
              color: const Color(0xFF12355B),
              borderRadius: BorderRadius.circular(5),
              onPressed: () {},
              child: const Text(
                'Execute',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddSnippetSheet extends StatelessWidget {
  const _AddSnippetSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 4,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  minSize: 0,
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: AppColors.accent, fontSize: 17),
                  ),
                ),
                const Spacer(),
                const Text(
                  'Add Snippet',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  minSize: 0,
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Padding(
                      padding: EdgeInsets.only(left: 16, bottom: 8),
                      child: Text(
                        'SNIPPET',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Container(
                      height: 84,
                      decoration: BoxDecoration(
                        color: AppColors.panel,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: const CupertinoTextField.borderless(
                        placeholder: 'Enter command...',
                        placeholderStyle: TextStyle(color: AppColors.textMuted, fontSize: 15),
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
                        maxLines: null,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Padding(
                      padding: EdgeInsets.only(left: 16, bottom: 8),
                      child: Text(
                        'NAME (OPTIONAL)',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.panel,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: const CupertinoTextField.borderless(
                        placeholder: 'Name',
                        placeholderStyle: TextStyle(color: AppColors.textMuted, fontSize: 17),
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 17),
                      ),
                    ),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context, rootNavigator: true).push(
                          CupertinoPageRoute<void>(
                            builder: (_) => const _ChooseServersScreen(),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.panel,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: const Row(
                          children: [
                            Text(
                              'Servers',
                              style: TextStyle(fontSize: 17, color: AppColors.textPrimary),
                            ),
                            Spacer(),
                            Text('0', style: TextStyle(fontSize: 17, color: AppColors.textMuted)),
                            SizedBox(width: 6),
                            Icon(CupertinoIcons.chevron_right, size: 14, color: AppColors.textMuted),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'You can run snippet on selected servers by one-click',
                        style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                      ),
                    ),
          ],
        ),
      ),
    );
  }
}

class _ChooseServersScreen extends StatefulWidget {
  const _ChooseServersScreen();

  @override
  State<_ChooseServersScreen> createState() => _ChooseServersScreenState();
}

class _ChooseServersScreenState extends State<_ChooseServersScreen> {
  static const _items = [
    'EezyToken',
    "Leroy's MacBook",
    'MacMini_Portainer',
    'MacMini_Tailscale',
    'Macbook',
    'Personal Website',
    'Proxmox',
  ];

  final Set<int> _selected = {0, 1, 2};

  void _toggle(int index) {
    setState(() {
      if (_selected.contains(index)) {
        _selected.remove(index);
      } else {
        _selected.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Choose Servers'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: AppColors.accent, fontSize: 17),
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Done',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.panel,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.panelStroke),
            ),
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _toggle(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            CupertinoIcons.check_mark,
                            size: 16,
                            color: _selected.contains(i)
                                ? AppColors.accent
                                : AppColors.textMuted.withOpacity(0.3),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _items[i],
                              style: const TextStyle(
                                fontSize: 17,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            minSize: 0,
                            onPressed: () {},
                            child: const Icon(
                              CupertinoIcons.bolt,
                              size: 16,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (i < _items.length - 1)
                    Padding(
                      padding: const EdgeInsets.only(left: 44),
                      child: Container(
                        height: 0.5,
                        color: AppColors.panelStroke,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExecuteScreen extends StatelessWidget {
  const _ExecuteScreen();

  static const _chips = [
    'All',
    'EezyToken',
    "Leroy's MacBook",
    'MacMini_Portainer',
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.panelAlt,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.panelAlt.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Execute'),
        previousPageTitle: 'Snippets',
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {},
          child: const Text(
            'Clear',
            style: TextStyle(color: AppColors.accent, fontSize: 17),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 34,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _chips.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final selected = index == 0;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.accent : AppColors.panel,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selected ? AppColors.accent : AppColors.panelStroke,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _chips[index],
                        style: TextStyle(
                          fontSize: 13,
                          color: selected ? AppColors.textPrimary : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
              Container(
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.accent, width: 1.2),
                ),
              ),
              const SizedBox(height: 12),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                color: AppColors.panel,
                borderRadius: BorderRadius.circular(5),
                minSize: 0,
                onPressed: () {},
                child: const Text(
                  'Execute',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.accent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 0.5,
                color: AppColors.panelStroke,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SnippetItem {
  const _SnippetItem({
    required this.title,
    required this.command,
  });

  final String title;
  final String command;
}
