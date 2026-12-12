import 'package:flutter/material.dart';

import '../../features/staffing/staffing_theme.dart';

/// Grey placeholder blocks used while mock/API data loads (FR-SHF-007, S-02).
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = 14,
    this.radius = 6,
  });

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: S.chip(context),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.itemCount = 6, this.padding});

  final int itemCount;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding ?? const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: itemCount,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, __) => const SkeletonListCard(),
    );
  }
}

class SkeletonListCard extends StatelessWidget {
  const SkeletonListCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: S.line(context)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: SkeletonBox(height: 16)),
              const SizedBox(width: 24),
              SkeletonBox(width: 56, height: 16),
            ],
          ),
          const SizedBox(height: 10),
          SkeletonBox(width: 180, height: 12),
          const SizedBox(height: 8),
          SkeletonBox(width: 140, height: 12),
          const SizedBox(height: 12),
          SkeletonBox(width: 110, height: 18, radius: 4),
        ],
      ),
    );
  }
}

class SkeletonDetail extends StatelessWidget {
  const SkeletonDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const SkeletonBox(height: 22, width: 200),
        const SizedBox(height: 16),
        for (var i = 0; i < 3; i++) ...[
          Container(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border.all(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 120, height: 14),
                const SizedBox(height: 10),
                SkeletonBox(height: 12),
                const SizedBox(height: 6),
                SkeletonBox(width: 220, height: 12),
                const SizedBox(height: 6),
                SkeletonBox(width: 160, height: 12),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
