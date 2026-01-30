import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class WarehouseDistributionChart extends StatelessWidget {
  const WarehouseDistributionChart({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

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
                Icons.warehouse_rounded,
                color: const Color(0xFF3B82F6),
                size: isMobile ? 20 : 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Distribución por Almacén',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 16 : 24),
          SizedBox(
            height: isMobile ? 200 : 280,
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: isMobile ? 35 : 50,
                      sections: [
                        PieChartSectionData(
                          color: const Color(0xFF3B82F6),
                          value: 45,
                          title: '45%',
                          radius: isMobile ? 45 : 60,
                          titleStyle: TextStyle(
                            fontSize: isMobile ? 12 : 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          color: const Color(0xFF10B981),
                          value: 28,
                          title: '28%',
                          radius: isMobile ? 45 : 60,
                          titleStyle: TextStyle(
                            fontSize: isMobile ? 12 : 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          color: const Color(0xFFF59E0B),
                          value: 18,
                          title: '18%',
                          radius: isMobile ? 45 : 60,
                          titleStyle: TextStyle(
                            fontSize: isMobile ? 12 : 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          color: const Color(0xFF8B5CF6),
                          value: 9,
                          title: '9%',
                          radius: isMobile ? 45 : 60,
                          titleStyle: TextStyle(
                            fontSize: isMobile ? 12 : 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _LegendItem(
                        color: const Color(0xFF3B82F6),
                        label: 'Almacén Central',
                        value: '561 prod.',
                        isDark: isDark,
                        isMobile: isMobile,
                      ),
                      SizedBox(height: isMobile ? 8 : 12),
                      _LegendItem(
                        color: const Color(0xFF10B981),
                        label: 'Almacén Norte',
                        value: '349 prod.',
                        isDark: isDark,
                        isMobile: isMobile,
                      ),
                      SizedBox(height: isMobile ? 8 : 12),
                      _LegendItem(
                        color: const Color(0xFFF59E0B),
                        label: 'Almacén Sur',
                        value: '224 prod.',
                        isDark: isDark,
                        isMobile: isMobile,
                      ),
                      SizedBox(height: isMobile ? 8 : 12),
                      _LegendItem(
                        color: const Color(0xFF8B5CF6),
                        label: 'Tienda Principal',
                        value: '113 prod.',
                        isDark: isDark,
                        isMobile: isMobile,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;
  final bool isDark;
  final bool isMobile;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
    required this.isDark,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: isMobile ? 12 : 16,
          height: isMobile ? 12 : 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: isMobile ? 11 : 13,
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white : Colors.grey.shade900,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: isMobile ? 10 : 11,
                  color: isDark ? Colors.white60 : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
