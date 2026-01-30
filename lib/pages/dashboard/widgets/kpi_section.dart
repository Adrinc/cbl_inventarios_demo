import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/widgets/kpi_card.dart';

class KpiSection extends StatelessWidget {
  const KpiSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Mock data - TODO: Replace with provider data
    final kpis = [
      {
        'title': 'Total Productos',
        'value': '1,247',
        'trend': '+5.2%',
        'isPositive': true,
        'icon': Icons.inventory_2_rounded,
        'color': const Color(0xFF3B82F6),
      },
      {
        'title': 'Valor Inventario',
        'value': '\$2,456,890',
        'trend': '+12.8%',
        'isPositive': true,
        'icon': Icons.attach_money_rounded,
        'color': const Color(0xFF10B981),
      },
      {
        'title': 'Alertas Activas',
        'value': '23',
        'trend': '-3',
        'isPositive': true,
        'icon': Icons.warning_rounded,
        'color': const Color(0xFFEF4444),
      },
      {
        'title': 'Movimientos Hoy',
        'value': '156',
        'trend': '+12',
        'isPositive': true,
        'icon': Icons.swap_horiz_rounded,
        'color': const Color(0xFF8B5CF6),
      },
    ];

    if (isMobile) {
      // Layout móvil: 2 columnas
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: kpis.length,
        itemBuilder: (context, index) {
          final kpi = kpis[index];
          return KpiCard(
            title: kpi['title'] as String,
            value: kpi['value'] as String,
            trend: kpi['trend'] as String,
            isPositiveTrend: kpi['isPositive'] as bool,
            icon: kpi['icon'] as IconData,
            color: kpi['color'] as Color,
          );
        },
      );
    }

    // Layout desktop: 4 columnas en una fila
    return Row(
      children: kpis.map((kpi) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: KpiCard(
              title: kpi['title'] as String,
              value: kpi['value'] as String,
              trend: kpi['trend'] as String,
              isPositiveTrend: kpi['isPositive'] as bool,
              icon: kpi['icon'] as IconData,
              color: kpi['color'] as Color,
            ),
          ),
        );
      }).toList()
        ..last = Expanded(
          child: KpiCard(
            title: kpis.last['title'] as String,
            value: kpis.last['value'] as String,
            trend: kpis.last['trend'] as String,
            isPositiveTrend: kpis.last['isPositive'] as bool,
            icon: kpis.last['icon'] as IconData,
            color: kpis.last['color'] as Color,
          ),
        ),
    );
  }
}
