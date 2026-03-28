import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show showModalBottomSheet;

import '../../../core/theme/app_colors.dart';

class ServersScreen extends StatefulWidget {
  const ServersScreen({super.key});

  @override
  State<ServersScreen> createState() => _ServersScreenState();
}

class _ServersScreenState extends State<ServersScreen> {
  static const _servers = [
    _ServerItem(name: 'EezyToken', host: 'leroy@100.112.230.37'),
    _ServerItem(name: "Leroy's MacBook", host: 'leroy@100.111.137.9'),
    _ServerItem(name: 'MacMini_Portainer', host: 'leroy@100.110.68.112'),
    _ServerItem(name: 'MacMini_Tailscale', host: 'leroy@100.109.145.119'),
    _ServerItem(name: 'Macbook', host: 'leroy@100.111.137.9'),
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
        middle: const Text('Servers'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: _showAddServerSheet,
          child: const Icon(
            CupertinoIcons.add,
            size: 22,
            color: AppColors.accent,
          ),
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
              const SizedBox(height: 16),
              // Settings section
              _FormSection(
                children: [
                  _SettingsRow(
                    title: 'Premium',
                    trailingText: 'Unlock all features',
                    trailing: const Icon(
                      CupertinoIcons.star,
                      size: 17,
                      color: AppColors.accent,
                    ),
                    accent: AppColors.accent,
                    onTap: () {},
                  ),
                  _SettingsRow(
                    title: 'Settings',
                    trailing: const Icon(
                      CupertinoIcons.chevron_right,
                      size: 14,
                      color: AppColors.textMuted,
                    ),
                    onTap: () {},
                  ),
                  _SettingsRow(
                    title: 'Keychain',
                    trailing: const Icon(
                      CupertinoIcons.chevron_right,
                      size: 14,
                      color: AppColors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(context, rootNavigator: true).push(
                        CupertinoPageRoute<void>(
                          builder: (_) => const _KeychainScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Padding(
                padding: EdgeInsets.only(left: 16, bottom: 8),
                child: Text(
                  'SERVERS',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              _FormSection(
                children: _servers.map((server) => _ServerRow(item: server)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddServerSheet() {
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
      builder: (_) => const _AddServerSheet(),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.panelStroke),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Container(height: 0.5, color: AppColors.panelStroke),
              ),
          ],
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.title,
    required this.trailing,
    required this.onTap,
    this.trailingText,
    this.accent = AppColors.textPrimary,
  });

  final String title;
  final String? trailingText;
  final Widget trailing;
  final VoidCallback onTap;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                color: accent,
              ),
            ),
            const Spacer(),
            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(width: 8),
            ],
            trailing,
          ],
        ),
      ),
    );
  }
}

class _ServerRow extends StatelessWidget {
  const _ServerRow({
    required this.item,
  });

  final _ServerItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.host,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 24,
            height: 18,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.accent, width: 1.1),
            ),
            child: const Center(
              child: Text(
                '>_',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddServerSheet extends StatelessWidget {
  const _AddServerSheet();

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
                  'Add Server',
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
            const SizedBox(height: 18),
            _SheetFormSection(
              children: [
                _SheetFormRow(title: 'Name', placeholder: 'Display Name'),
                _SheetFormRow(title: 'Host', placeholder: 'IP or Domain'),
                _SheetFormRow(title: 'Port', value: '22'),
              ],
            ),
            const SizedBox(height: 22),
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                'AUTHENTICATION',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            _SheetFormSection(
              children: [
                _SheetFormRow(title: 'User', value: 'root'),
                _SheetFormRow(title: 'Password', placeholder: 'Password'),
              ],
            ),
            const SizedBox(height: 16),
            _SheetFormSection(
              children: [
                _SheetFormRow(
                  title: 'SSH Key',
                  value: 'Auto',
                  valueColor: AppColors.accent,
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'You can manage keys in Servers > Keychain. ServerWhiz will try all keys by default.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: AppColors.panel,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  const Text(
                    'Show in Status',
                    style: TextStyle(fontSize: 17, color: AppColors.textPrimary),
                  ),
                  const Spacer(),
                  CupertinoSwitch(
                    value: true,
                    onChanged: (_) {},
                    activeTrackColor: AppColors.success,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetFormSection extends StatelessWidget {
  const _SheetFormSection({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Container(height: 0.5, color: AppColors.panelStroke),
              ),
          ],
        ],
      ),
    );
  }
}

class _SheetFormRow extends StatelessWidget {
  const _SheetFormRow({
    required this.title,
    this.value,
    this.placeholder,
    this.valueColor = AppColors.textMuted,
    this.showChevron = false,
  });

  final String title;
  final String? value;
  final String? placeholder;
  final Color valueColor;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          if (value != null)
            Text(
              value!,
              style: TextStyle(fontSize: 17, color: valueColor),
            )
          else if (placeholder != null)
            Text(
              placeholder!,
              style: const TextStyle(fontSize: 17, color: AppColors.textMuted),
            ),
          if (showChevron) ...[
            const SizedBox(width: 6),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 14,
              color: AppColors.textMuted,
            ),
          ],
        ],
      ),
    );
  }
}

class _KeychainScreen extends StatelessWidget {
  const _KeychainScreen();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Keychain'),
        previousPageTitle: 'Servers',
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {},
          child: const Icon(
            CupertinoIcons.add,
            size: 22,
            color: AppColors.accent,
          ),
        ),
      ),
      child: const SafeArea(
        child: SizedBox.expand(),
      ),
    );
  }
}

class _ServerItem {
  const _ServerItem({
    required this.name,
    required this.host,
  });

  final String name;
  final String host;
}
