import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show showModalBottomSheet;

import '../../../core/theme/app_colors.dart';

class PodsScreen extends StatefulWidget {
  const PodsScreen({super.key});

  @override
  State<PodsScreen> createState() => _PodsScreenState();
}

class _PodsScreenState extends State<PodsScreen> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: const Text('Pods'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: _showAddPodSheet,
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
              const SizedBox(height: 18),
              const SizedBox(height: 420),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddPodSheet() {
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
      builder: (_) => const _AddPodSheet(),
    );
  }
}

class _AddPodSheet extends StatelessWidget {
  const _AddPodSheet();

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
                  'Pod',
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
            _FormSection(
              children: [
                _FormRow(title: 'Name', placeholder: 'Name'),
                _FormRow(title: 'Servers', value: '0', showChevron: true),
              ],
            ),
            const SizedBox(height: 22),
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                'DOCKER',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            _FormSection(
              children: [
                _FormRow(title: 'Image', placeholder: 'Image'),
                _FormRow(title: 'Options', showChevron: true),
                _FormRow(title: 'CMD', placeholder: 'CMD'),
              ],
            ),
            const SizedBox(height: 16),
            _FormSection(
              children: [
                _FormRow(title: 'Ports', value: '0', showChevron: true),
                _FormRow(title: 'Environments', value: '0', showChevron: true),
                _FormRow(title: 'Mounts', value: '0', showChevron: true),
                _FormRow(title: 'Labels', value: '0', showChevron: true),
              ],
            ),
            const SizedBox(height: 22),
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                'PREVIEW',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.panel,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'docker run -d --name BD90A470-EED0-47B1-80A6-FB972A4D9655 -i CATID-BD90A47D-EED0-47B1-80A6-FB972A4D9655',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textPrimary,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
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

class _FormRow extends StatelessWidget {
  const _FormRow({
    required this.title,
    this.value,
    this.placeholder,
    this.showChevron = false,
  });

  final String title;
  final String? value;
  final String? placeholder;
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
              style: const TextStyle(
                fontSize: 17,
                color: AppColors.textMuted,
              ),
            )
          else if (placeholder != null)
            Text(
              placeholder!,
              style: const TextStyle(
                fontSize: 17,
                color: AppColors.textMuted,
              ),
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
