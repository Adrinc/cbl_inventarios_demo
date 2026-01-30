import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class RecentAlertsWidget extends StatelessWidget {
  const RecentAlertsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Mock data - TODO: Replace with provider data
    final alerts = [
      {
        'title': 'Stock bajo: Papel Bond A4',
        'description': 'Solo quedan 8 unidades',
        'time': 'Hace 15 min',
        'severity': 'high',
        'icon': Icons.inventory_2_rounded,
      },
      {
        'title': 'Producto sin movimiento',
        'description': 'Silla Ergonómica X200 - 45 días',
        'time': 'Hace 1 hora',
        'severity': 'medium',
        'icon': Icons.schedule_rounded,
      },
      {
        'title': 'Discrepancia de inventario',
        'description': 'Almacén Norte - 3 productos',
        'time': 'Hace 2 horas',
        'severity': 'high',
        'icon': Icons.error_outline_rounded,
      },
      {
        'title': 'Stock crítico: Tinta Impresora',
        'description': 'Solo quedan 2 unidades',
        'time': 'Hace 3 horas',
        'severity': 'critical',
        'icon': Icons.warning_rounded,
      },
      {
        'title': 'Transferencia pendiente',
        'description': 'De Almacén Central a Sur',
        'time': 'Hace 5 horas',
        'severity': 'low',
        'icon': Icons.local_shipping_rounded,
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
                Icons.notifications_active_rounded,
                color: const Color(0xFFEF4444),
                size: isMobile ? 20 : 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Alertas Recientes',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  // TODO: Navigate to alerts page
                },
                child: Text(
                  'Ver todas',
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 13,
                    color: const Color(0xFF3B82F6),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: alerts.length,
            separatorBuilder: (context, index) => Divider(
              height: isMobile ? 16 : 20,
              color: isDark ? Colors.white10 : Colors.grey.shade200,
            ),
            itemBuilder: (context, index) {
              final alert = alerts[index];
              final severity = alert['severity'] as String;
              final color = _getSeverityColor(severity);

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    width: isMobile ? 32 : 36,
                    height: isMobile ? 32 : 36,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      alert['icon'] as IconData,
                      color: color,
                      size: isMobile ? 16 : 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          alert['title'] as String,
                          style: TextStyle(
                            fontSize: isMobile ? 13 : 14,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : Colors.grey.shade900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          alert['description'] as String,
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 12,
                            color:
                                isDark ? Colors.white70 : Colors.grey.shade700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          alert['time'] as String,
                          style: TextStyle(
                            fontSize: isMobile ? 10 : 11,
                            color:
                                isDark ? Colors.white60 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'critical':
        return const Color(0xFFEF4444);
      case 'high':
        return const Color(0xFFF59E0B);
      case 'medium':
        return const Color(0xFF3B82F6);
      case 'low':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFF6B7280);
    }
  }
}
