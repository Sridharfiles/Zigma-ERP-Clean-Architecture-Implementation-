import 'package:material_ui/material_ui.dart';

import '../../core/theme/zigma_theme.dart';

/// Executive KPI metrics bar shown on the Zigma employee directory homepage.
class EmployeeStatsBar extends StatelessWidget {
  const EmployeeStatsBar({
    super.key,
    required this.totalEmployees,
    required this.filteredCount,
    required this.companyCount,
    required this.cityCount,
  });

  final int totalEmployees;
  final int filteredCount;
  final int companyCount;
  final int cityCount;

  @override
  Widget build(BuildContext context) {
    final stats = [
      _StatData(
        label: 'Total Workforce',
        subtitle: 'Active directory',
        value: '$totalEmployees',
        accent: ZigmaTheme.accentIndigo,
      ),
      _StatData(
        label: 'Matching Results',
        subtitle:
            filteredCount == totalEmployees ? 'All shown' : 'Filtered view',
        value: '$filteredCount',
        accent: ZigmaTheme.successEmerald,
      ),
      _StatData(
        label: 'Partner Companies',
        subtitle: 'Organizations',
        value: '$companyCount',
        accent: ZigmaTheme.primaryNavy,
      ),
      _StatData(
        label: 'Global Cities',
        subtitle: 'Office hubs',
        value: '$cityCount',
        accent: ZigmaTheme.infoSky,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;
        if (isWide) {
          return Row(
            children: [
              for (var i = 0; i < stats.length; i++) ...[
                Expanded(child: _StatCard(data: stats[i])),
                if (i < stats.length - 1) const SizedBox(width: 14),
              ],
            ],
          );
        }

        final isCompact = constraints.maxWidth < 380;
        final cardWidth = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: stats
              .map(
                (stat) => SizedBox(
                  width: cardWidth,
                  child: _StatCard(data: stat, isCompact: isCompact),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _StatData {
  const _StatData({
    required this.label,
    required this.subtitle,
    required this.value,
    required this.accent,
  });

  final String label;
  final String subtitle;
  final String value;
  final Color accent;
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.data,
    this.isCompact = false,
  });

  final _StatData data;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isCompact ? 14 : 16),
      decoration: BoxDecoration(
        color: ZigmaTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ZigmaTheme.borderSubtle),
        boxShadow: ZigmaTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 4,
            decoration: BoxDecoration(
              color: data.accent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            data.value,
            style: const TextStyle(
              color: ZigmaTheme.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 24,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            data.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: ZigmaTheme.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            data.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: ZigmaTheme.textMuted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
