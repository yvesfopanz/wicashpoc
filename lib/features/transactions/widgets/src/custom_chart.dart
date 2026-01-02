import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class DonutChartWidget extends StatelessWidget with AppContextMixin {
  final double totalAmount;
  final double percentage;
  final List<ChartSegment> segments;
  final double size;

  const DonutChartWidget({
    super.key,
    required this.totalAmount,
    required this.percentage,
    required this.segments,
    this.size = 260,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: DonutChartPainter(segments: segments),
              ),

              Container(
                height: c.sizes.height(context) * 0.2,
                width: c.sizes.height(context) * 0.2,
                padding: c.paddings.h22V50,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.almostWhite),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '\$$totalAmount',
                      style: boldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize28),
                    ),
                    Text(
                      '(${percentage.toInt()}%)',
                      style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: c.sizes.height(context) * 0.03),
        Padding(
          padding: c.paddings.horizontal20,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: segments.map((segment) => _buildLegendItem(segment)).toList(),
          ),
        ),
        SizedBox(height: c.sizes.height(context) * 0.016),
      ],
    );
  }

  Widget _buildLegendItem(ChartSegment segment) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: segment.color, shape: BoxShape.circle),
        ),
        SizedBox(width: c.sizes.spacing6),
        Text(
          segment.label,
          style: mediumStyle.copyWith(fontSize: c.sizes.fontSize10, color: AppColors.subtitle),
        ),
      ],
    );
  }
}
