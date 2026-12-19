import 'package:flutter/material.dart';

/// Bir sütun grubu: etiket + her seri için bir değer (ör. faturalanan / tahsil edilen).
class ChartBucket {
  const ChartBucket(this.label, this.series);
  final String label;
  final List<double> series;
}

/// Yatay kaydırılabilir gruplu sütun grafiği (web'deki BarChart karşılığı).
class BarChart extends StatelessWidget {
  const BarChart({
    super.key,
    required this.data,
    required this.colors,
    required this.legend,
    required this.fmt,
    this.height = 200,
  });

  final List<ChartBucket> data;
  final List<Color> colors;
  final List<String> legend;
  final String Function(double) fmt;
  final double height;

  static const _labelArea = 40.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final max = data.fold<double>(
      1,
      (m, b) => b.series.fold<double>(m, (mm, v) => v > mm ? v : mm),
    );
    final barArea = height - _labelArea;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (legend.isNotEmpty)
          Wrap(
            spacing: 12,
            children: [
              for (var i = 0; i < legend.length; i++)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 10, height: 10, color: colors[i % colors.length]),
                    const SizedBox(width: 4),
                    Text(legend[i], style: theme.textTheme.bodySmall),
                  ],
                ),
            ],
          ),
        const SizedBox(height: 8),
        SizedBox(
          height: height,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final bucket in data)
                  Tooltip(
                    message: [
                      bucket.label,
                      for (var i = 0; i < bucket.series.length; i++) fmt(bucket.series[i]),
                    ].join('\n'),
                    child: SizedBox(
                      width: 52,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            height: barArea,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (var i = 0; i < bucket.series.length; i++)
                                  Container(
                                    width: 12,
                                    margin: const EdgeInsets.symmetric(horizontal: 1),
                                    height: (bucket.series[i] / max) * barArea,
                                    color: colors[i % colors.length],
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: _labelArea,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                bucket.label,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
