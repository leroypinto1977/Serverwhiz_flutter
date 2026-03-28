import 'dart:math' as math;

import 'package:flutter/cupertino.dart';

import '../../../core/theme/app_colors.dart';
import '../data/status_mock_data.dart';

class StatusDetailScreen extends StatelessWidget {
  const StatusDetailScreen({
    required this.model,
    super.key,
  });

  final StatusCardModel model;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: Text(model.title),
        previousPageTitle: 'Status',
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                model.title,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ubuntu 24.04.3 LTS (Noble Numbat)',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 10),
              const _DetailSummaryCard(),
              const SizedBox(height: 8),
              const _MemoryCard(),
              const SizedBox(height: 8),
              const _NetworkCard(),
              const SizedBox(height: 14),
              const _DiskCard(
                mount: '/',
                device: '/dev/vda1',
                fs: 'EXT4',
                usage: '45G/47G',
                readSpeed: '0 M/s',
                writeSpeed: '15 K/s',
                bytes: '702 M',
              ),
              const SizedBox(height: 8),
              const _DiskCard(
                mount: '/boot/efi',
                device: '/dev/vda15',
                fs: 'VFAT',
                usage: '98M/104M',
                readSpeed: '0 M/s',
                writeSpeed: '0 M/s',
                bytes: '512 B',
              ),
              const SizedBox(height: 8),
              const _DiskCard(
                mount: '/boot',
                device: '/dev/vda16',
                fs: 'EXT4',
                usage: '757M/880M',
                readSpeed: '0 M/s',
                writeSpeed: '0 M/s',
                bytes: '153 K',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailSummaryCard extends StatelessWidget {
  const _DetailSummaryCard();

  @override
  Widget build(BuildContext context) {
    return const _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '3',
                      style: TextStyle(
                        fontSize: 39,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Text(
                        '%',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _SmallRingGauge(
                size: 48,
                rings: [
                  _GaugeRingSpec(color: AppColors.danger, progress: 0.92),
                  _GaugeRingSpec(color: AppColors.warning, progress: 0.74),
                  _GaugeRingSpec(color: AppColors.success, progress: 0.52),
                ],
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              _MiniMetric(title: 'SYS', value: '2 %', color: AppColors.danger),
              _MiniMetric(title: 'USER', value: '0 %', color: AppColors.success),
              _MiniMetric(title: 'IOWAIT', value: '0 %', color: Color(0xFFC35BFF)),
              _MiniMetric(title: 'STEAL', value: '0 %', color: AppColors.warning),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              _MiniMetric(title: 'CORES', value: '1'),
              _MiniMetric(title: 'IDLE', value: '30 %'),
              _MiniMetric(title: 'UPTIME', value: '1 M'),
              _MiniMetric(title: 'LOAD', value: '1,5,15m'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  const _MemoryCard();

  @override
  Widget build(BuildContext context) {
    return const _Panel(
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                _MiniMetric(title: 'FREE', value: '1.1 G'),
                _MiniMetric(title: 'USED', value: '182 M', color: AppColors.success),
                _MiniMetric(title: 'PAGE CACHE', value: '644 M'),
              ],
            ),
          ),
          _SmallRingGauge(
            size: 40,
            rings: [
              _GaugeRingSpec(color: AppColors.success, progress: 0.26),
            ],
            centerText: '26%',
          ),
        ],
      ),
    );
  }
}

class _NetworkCard extends StatelessWidget {
  const _NetworkCard();

  @override
  Widget build(BuildContext context) {
    return const _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _TopMetric(title: '↑/S', value: '6 K/s')),
              Expanded(child: _TopMetric(title: '↓/S', value: '2 K/s')),
              Expanded(child: _TopMetric(title: '↑', value: '254 K')),
              Expanded(child: _TopMetric(title: '↓', value: '21 M')),
              _SmallRingGauge(
                size: 44,
                rings: [
                  _GaugeRingSpec(color: AppColors.success, progress: 0.64),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          _Separator(),
          SizedBox(height: 10),
          _InterfaceRow(
            name: 'eth0',
            ip: '10.47.0.5',
            upSpeed: '4 K/s',
            downSpeed: '2 K/s',
            upTotal: '218 K',
            downTotal: '21 M',
            ringColor: AppColors.success,
          ),
          SizedBox(height: 10),
          _Separator(),
          SizedBox(height: 10),
          _InterfaceRow(
            name: 'eth1',
            ip: '10.122.0.2',
            upSpeed: '10 B/s',
            downSpeed: '0 M/s',
            upTotal: '2 K',
            downTotal: '706 B',
            ringColor: AppColors.warning,
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                'VIRTUAL INTERFACES',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Text(
                '1',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                CupertinoIcons.chevron_right,
                size: 14,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DiskCard extends StatelessWidget {
  const _DiskCard({
    required this.mount,
    required this.device,
    required this.fs,
    required this.usage,
    required this.readSpeed,
    required this.writeSpeed,
    required this.bytes,
  });

  final String mount;
  final String device;
  final String fs;
  final String usage;
  final String readSpeed;
  final String writeSpeed;
  final String bytes;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mount,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      device,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    fs,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    usage,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              const _DiskUsageBar(),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _TopMetric(title: 'R', value: readSpeed)),
              Expanded(child: _TopMetric(title: 'W', value: writeSpeed)),
              Expanded(child: _TopMetric(title: 'BYTES', value: bytes)),
              const Expanded(child: _TopMetric(title: 'IOPS', value: '0')),
              const Expanded(child: _TopMetric(title: 'WAIT', value: '0')),
            ],
          ),
        ],
      ),
    );
  }
}

class _InterfaceRow extends StatelessWidget {
  const _InterfaceRow({
    required this.name,
    required this.ip,
    required this.upSpeed,
    required this.downSpeed,
    required this.upTotal,
    required this.downTotal,
    required this.ringColor,
  });

  final String name;
  final String ip;
  final String upSpeed;
  final String downSpeed;
  final String upTotal;
  final String downTotal;
  final Color ringColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    CupertinoIcons.wifi,
                    size: 12,
                    color: ringColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '↑/S $upSpeed',
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                '↓/S $downSpeed',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  ip,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '↑ $upTotal',
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  '↓ $downTotal',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        _SmallRingGauge(
          size: 34,
          rings: [
            _GaugeRingSpec(color: ringColor, progress: 0.64),
          ],
        ),
      ],
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator();

  @override
  Widget build(BuildContext context) {
    return Container(height: 0.5, color: AppColors.panelStroke);
  }
}

class _TopMetric extends StatelessWidget {
  const _TopMetric({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.title,
    required this.value,
    this.color = AppColors.textMuted,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.panelStroke),
      ),
      child: child,
    );
  }
}

class _GaugeRingSpec {
  const _GaugeRingSpec({
    required this.color,
    required this.progress,
  });

  final Color color;
  final double progress;
}

class _SmallRingGauge extends StatelessWidget {
  const _SmallRingGauge({
    required this.size,
    required this.rings,
    this.centerText,
  });

  final double size;
  final List<_GaugeRingSpec> rings;
  final String? centerText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SmallRingGaugePainter(rings: rings),
        child: Center(
          child: centerText == null
              ? null
              : Text(
                  centerText!,
                  style: TextStyle(
                    fontSize: size * 0.18,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}

class _SmallRingGaugePainter extends CustomPainter {
  const _SmallRingGaugePainter({
    required this.rings,
  });

  final List<_GaugeRingSpec> rings;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.inactiveGauge;

    for (var i = 0; i < rings.length; i++) {
      final radius = (size.width / 2) - 5 - (i * 6);
      final stroke = math.max(3.0, 5.0 - i.toDouble());
      base.strokeWidth = stroke;
      canvas.drawCircle(center, radius, base);

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = rings[i].color;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -2.18,
        4.08 * rings[i].progress,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SmallRingGaugePainter oldDelegate) {
    return oldDelegate.rings != rings;
  }
}

class _DiskUsageBar extends StatelessWidget {
  const _DiskUsageBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0x47000000),
        borderRadius: BorderRadius.circular(5),
      ),
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 10,
        height: 8,
        decoration: BoxDecoration(
          color: AppColors.success,
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}
