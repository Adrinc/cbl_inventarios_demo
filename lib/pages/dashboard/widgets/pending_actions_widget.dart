import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class PendingActionsWidget extends StatelessWidget {
  const PendingActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Mock data - TODO: Replace with provider data
    final actions = [
      {
        'title': 'Reorden necesario',
        'count': 12,
        'description': 'productos por debajo del stock mínimo',
        'icon': Icons.shopping_cart_rounded,
        'color': const Color(0xFF3B82F6),
        'action': 'Ver productos',
      },
      {
        'title': 'Transferencias pendientes',
        'count': 5,
        'description': 'movimientos por confirmar',
        'icon': Icons.local_shipping_rounded,
        'color': const Color(0xFFF59E0B),
        'action': 'Revisar',
      },
      {
        'title': 'Ajustes de inventario',
        'count': 8,
        'description': 'discrepancias por resolver',
        'icon': Icons.tune_rounded,
        'color': const Color(0xFF8B5CF6),
        'action': 'Ajustar',
      },
      {
        'title': 'Productos para revisar',
        'count': 15,
        'description': 'sin movimiento en 60 días',
        'icon': Icons.assignment_late_rounded,
        'color': const Color(0xFFEF4444),
        'action': 'Ver lista',
      },
    ];

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.checklist_rounded,
                color: const Color(0xFF8B5CF6),
                size: isMobile ? 20 : 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Acciones Pendientes',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: actions.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: isMobile ? 12 : 16),
            itemBuilder: (context, index) {
              final action = actions[index];
              final color = action['color'] as Color;

              return InkWell(
                onTap: () {
                  // TODO: Navigate to corresponding action
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: EdgeInsets.all(isMobile ? 12 : 14),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: color.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Icon and count
                      Container(
                        width: isMobile ? 48 : 56,
                        height: isMobile ? 48 : 56,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Icon(
                                action['icon'] as IconData,
                                color: color,
                                size: isMobile ? 20 : 24,
                              ),
                            ),
                            Positioned(
                              top: 2,
                              right: 2,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${action['count']}',
                                  style: TextStyle(
                                    fontSize: isMobile ? 9 : 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              action['title'] as String,
                              style: TextStyle(
                                fontSize: isMobile ? 13 : 14,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? Colors.white
                                    : Colors.grey.shade900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              action['description'] as String,
                              style: TextStyle(
                                fontSize: isMobile ? 11 : 12,
                                color: isDark
                                    ? Colors.white70
                                    : Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Action button
                      Icon(
                        Icons.chevron_right_rounded,
                        color: color,
                        size: isMobile ? 20 : 24,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
