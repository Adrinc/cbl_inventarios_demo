import 'package:flutter/material.dart';

enum MovementType {
  entry,
  exit,
  transfer,
  adjustment,
  shrinkage,
  return_,
}

class MovementTypeBadge extends StatelessWidget {
  final MovementType type;
  final bool compact;

  const MovementTypeBadge({
    super.key,
    required this.type,
    this.compact = false,
  });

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
          SizedBox(width: compact ? 4 : 6),
          Text(
            config.label,
            style: TextStyle(
              color: config.color,
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  _BadgeConfig _getConfig() {
    switch (type) {
      case MovementType.entry:
        return _BadgeConfig(
          color: const Color(0xFF10B981),
          label: 'Entrada',
          icon: Icons.arrow_downward_rounded,
        );
      case MovementType.exit:
        return _BadgeConfig(
          color: const Color(0xFFEF4444),
          label: 'Salida',
          icon: Icons.arrow_upward_rounded,
        );
      case MovementType.transfer:
        return _BadgeConfig(
          color: const Color(0xFF3B82F6),
          label: 'Transferencia',
          icon: Icons.swap_horiz_rounded,
        );
      case MovementType.adjustment:
        return _BadgeConfig(
          color: const Color(0xFF8B5CF6),
          label: 'Ajuste',
          icon: Icons.tune_rounded,
        );
      case MovementType.shrinkage:
        return _BadgeConfig(
          color: const Color(0xFFF59E0B),
          label: 'Merma',
          icon: Icons.trending_down_rounded,
        );
      case MovementType.return_:
        return _BadgeConfig(
          color: const Color(0xFF06B6D4),
          label: 'Devolución',
          icon: Icons.undo_rounded,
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

// Helper function to get MovementType from string
MovementType getMovementTypeFromString(String type) {
  switch (type.toLowerCase()) {
    case 'entrada':
      return MovementType.entry;
    case 'salida':
      return MovementType.exit;
    case 'transferencia':
      return MovementType.transfer;
    case 'ajuste':
      return MovementType.adjustment;
    case 'merma':
      return MovementType.shrinkage;
    case 'devolución':
      return MovementType.return_;
    default:
      return MovementType.entry;
  }
}

String getMovementTypeLabel(MovementType type) {
  switch (type) {
    case MovementType.entry:
      return 'Entrada';
    case MovementType.exit:
      return 'Salida';
    case MovementType.transfer:
      return 'Transferencia';
    case MovementType.adjustment:
      return 'Ajuste';
    case MovementType.shrinkage:
      return 'Merma';
    case MovementType.return_:
      return 'Devolución';
  }
}
