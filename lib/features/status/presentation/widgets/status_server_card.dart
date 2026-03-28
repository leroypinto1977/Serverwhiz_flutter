import 'package:flutter/cupertino.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/status_mock_data.dart';

class StatusServerCard extends StatelessWidget {
  const StatusServerCard({
    required this.model,
    super.key,
  });

  final StatusCardModel model;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final compact = width < 360;
        final gaugeSize = compact ? 52.0 : 56.0;
        final gaugeLabelSize = compact ? 12.0 : 13.0;
        final cardPadding = compact ? 14.0 : 15.0;
        final metricColumnWidth = compact ? 48.0 : 54.0;
        final metricGap = compact ? 8.0 : 11.0;
        final gaugeGap = compact ? 8.0 : 10.0;

        return Container(
          padding: EdgeInsets.all(cardPadding),
          decoration: BoxDecoration(
            color: AppColors.panel,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.panelStroke),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      model.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Icon(
                    CupertinoIcons.chart_bar_alt_fill,
                    color: AppColors.accent,
                    size: 17,
                  ),
                  const SizedBox(width: 9),
                  Container(
                    width: 28,
                    height: 19,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.5),
                      border: Border.all(color: AppColors.accent, width: 1.25),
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
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GaugeColumn(
                    width: gaugeSize + 4,
                    labelSize: gaugeLabelSize,
                    label: 'Load',
                    child: _CircleGauge(
                      size: gaugeSize,
                      percent: model.loadPercent,
                      isLoad: true,
                    ),
                  ),
                  SizedBox(width: gaugeGap),
                  _GaugeColumn(
                    width: gaugeSize + 4,
                    labelSize: gaugeLabelSize,
                    label: 'Mem',
                    child: _CircleGauge(
                      size: gaugeSize,
                      percent: model.memoryPercent / 100,
                      centerText: '${model.memoryPercent}%',
                    ),
                  ),
                  SizedBox(width: metricGap),
                  _MetricColumn(
                    width: metricColumnWidth,
                    topValue: '${model.uploadValue}',
                    topUnit: model.uploadUnit,
                    topLabel: '↑/s',
                    bottomValue: '${model.downloadValue}',
                    bottomUnit: model.downloadUnit,
                    bottomLabel: '↓/s',
                    accent: model.isActive ? AppColors.success : AppColors.textSecondary,
                  ),
                  SizedBox(width: metricGap),
                  _MetricColumn(
                    width: metricColumnWidth,
                    topValue: '${model.readValue}',
                    topUnit: model.readUnit,
                    topLabel: 'read/s',
                    bottomValue: '${model.writeValue}',
                    bottomUnit: model.writeUnit,
                    bottomLabel: 'write/s',
                    accent: AppColors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GaugeColumn extends StatelessWidget {
  const _GaugeColumn({
    required this.width,
    required this.labelSize,
    required this.label,
    required this.child,
  });

  final double width;
  final double labelSize;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: labelSize,
              color: AppColors.textSecondary,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.width,
    required this.topValue,
    required this.topUnit,
    required this.topLabel,
    required this.bottomValue,
    required this.bottomUnit,
    required this.bottomLabel,
    required this.accent,
  });

  final double width;
  final String topValue;
  final String topUnit;
  final String topLabel;
  final String bottomValue;
  final String bottomUnit;
  final String bottomLabel;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MetricValue(value: topValue, unit: topUnit, label: topLabel, color: accent),
          const SizedBox(height: 8),
          _MetricValue(value: bottomValue, unit: bottomUnit, label: bottomLabel, color: accent),
        ],
      ),
    );
  }
}

class _MetricValue extends StatelessWidget {
  const _MetricValue({
    required this.value,
    required this.unit,
    required this.label,
    required this.color,
  });

  final String value;
  final String unit;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(color: color),
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              TextSpan(
                text: unit,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.textSecondary,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _CircleGauge extends StatelessWidget {
  const _CircleGauge({
    required this.size,
    required this.percent,
    this.isLoad = false,
    this.centerText,
  });

  final double size;
  final double percent;
  final bool isLoad;
  final String? centerText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GaugePainter(
          size: size,
          percent: percent,
          isLoad: isLoad,
        ),
        child: Center(
          child: centerText == null
              ? null
              : Text(
                  centerText!,
                  style: TextStyle(
                    fontSize: size * 0.18,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter({
    required this.size,
    required this.percent,
    required this.isLoad,
  });

  final double size;
  final double percent;
  final bool isLoad;

  @override
  void paint(Canvas canvas, Size paintSize) {
    final center = paintSize.center(Offset.zero);

    if (isLoad) {
      _drawBaseRing(canvas, center, size * 0.405, size * 0.11);
      _drawBaseRing(canvas, center, size * 0.305, size * 0.105);
      _drawBaseRing(canvas, center, size * 0.215, size * 0.095);
      _drawArc(canvas, center, size * 0.405, size * 0.11, 0.94, AppColors.danger, startFactor: -2.1);
      _drawArc(canvas, center, size * 0.305, size * 0.105, 0.75, AppColors.warning, startFactor: -2.08);
      _drawArc(canvas, center, size * 0.215, size * 0.095, 0.50, AppColors.success, startFactor: -2.0);
    } else {
      _drawBaseRing(canvas, center, size * 0.36, size * 0.11);
      _drawArc(
        canvas,
        center,
        size * 0.36,
        size * 0.11,
        percent.clamp(0.05, 1.0),
        AppColors.success,
        startFactor: 1.9,
      );
      _drawArc(
        canvas,
        center,
        size * 0.36,
        size * 0.11,
        0.38,
        AppColors.textSecondary.withOpacity(0.82),
        startFactor: -2.2,
      );
    }
  }

  void _drawBaseRing(Canvas canvas, Offset center, double radius, double strokeWidth) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = AppColors.inactiveGauge;
    canvas.drawCircle(center, radius, paint);
  }

  void _drawArc(
    Canvas canvas,
    Offset center,
    double radius,
    double strokeWidth,
    double sweepFactor,
    Color color, {
    double startFactor = -1.85,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = color;

    canvas.drawArc(
      rect,
      startFactor,
      4.28 * sweepFactor,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) {
    return oldDelegate.size != size || oldDelegate.percent != percent || oldDelegate.isLoad != isLoad;
  }
}
