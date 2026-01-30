import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';

enum StockLevel {
  normal,
  low,
  outOfStock,
}

class StockBadge extends StatelessWidget {
  final int stock;
  final bool compact;

  const StockBadge({
    super.key,
    required this.stock,
    this.compact = false,
  });

  StockLevel get level {
    if (stock == 0) return StockLevel.outOfStock;
    if (stock <= stockLowThreshold) return StockLevel.low;
    return StockLevel.normal;
  }

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: config.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(compact ? 10 : 12),
        border: Border.all(
          color: config.color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            config.icon,
            color: config.color,
            size: compact ? 14 : 16,
          ),
          if (!compact) ...[
            const SizedBox(width: 6),
            Text(
              config.label,
              style: TextStyle(
                color: config.color,
                fontSize: compact ? 11 : 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  _BadgeConfig _getConfig() {
    switch (level) {
      case StockLevel.normal:
        return _BadgeConfig(
          color: const Color(0xFF10B981),
          label: 'Normal',
          icon: Icons.check_circle_rounded,
        );
      case StockLevel.low:
        return _BadgeConfig(
          color: const Color(0xFFF59E0B),
          label: 'Bajo',
          icon: Icons.warning_rounded,
        );
      case StockLevel.outOfStock:
        return _BadgeConfig(
          color: const Color(0xFFEF4444),
          label: 'Agotado',
          icon: Icons.cancel_rounded,
        );
    }
  }
}

class _BadgeConfig {
  final Color color;
  final String label;
  final IconData icon;

  _BadgeConfig({
    required this.color,
    required this.label,
    required this.icon,
  });
}
