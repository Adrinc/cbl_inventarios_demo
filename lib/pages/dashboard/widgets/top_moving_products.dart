import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class TopMovingProducts extends StatelessWidget {
  const TopMovingProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Mock data - TODO: Replace with provider data
    final products = [
      {
        'name': 'Laptop HP ProBook 450',
        'sku': 'ELEC-001',
        'movements': 145,
        'trend': 'up',
      },
      {
        'name': 'Mouse Logitech MX Master',
        'sku': 'ELEC-023',
        'movements': 128,
        'trend': 'up',
      },
      {
        'name': 'Teclado Mecánico RGB',
        'sku': 'ELEC-045',
        'movements': 112,
        'trend': 'down',
      },
      {
        'name': 'Monitor Samsung 27"',
        'sku': 'ELEC-012',
        'movements': 98,
        'trend': 'up',
      },
      {
        'name': 'Audífonos Sony WH-1000XM4',
        'sku': 'ELEC-067',
        'movements': 87,
        'trend': 'up',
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
                Icons.local_fire_department_rounded,
                color: const Color(0xFFEF4444),
                size: isMobile ? 20 : 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Productos Más Movidos',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                ),
              ),
              Text(
                'Últimos 7 días',
                style: TextStyle(
                  fontSize: isMobile ? 11 : 12,
                  color: isDark ? Colors.white60 : Colors.grey.shade600,
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            separatorBuilder: (context, index) => Divider(
              height: isMobile ? 16 : 20,
              color: isDark ? Colors.white10 : Colors.grey.shade200,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              final isUp = product['trend'] == 'up';

              return Row(
                children: [
                  // Ranking number
                  Container(
                    width: isMobile ? 24 : 28,
                    height: isMobile ? 24 : 28,
                    decoration: BoxDecoration(
                      color: index == 0
                          ? const Color(0xFFF59E0B).withOpacity(0.2)
                          : (isDark ? Colors.white10 : Colors.grey.shade100),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: isMobile ? 12 : 14,
                          fontWeight: FontWeight.bold,
                          color: index == 0
                              ? const Color(0xFFF59E0B)
                              : (isDark
                                  ? Colors.white70
                                  : Colors.grey.shade700),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Product info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product['name'] as String,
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
                          product['sku'] as String,
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 12,
                            color:
                                isDark ? Colors.white60 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Movements count
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${product['movements']}',
                        style: TextStyle(
                          fontSize: isMobile ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.grey.shade900,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            isUp
                                ? Icons.arrow_upward_rounded
                                : Icons.arrow_downward_rounded,
                            color: isUp
                                ? const Color(0xFF10B981)
                                : const Color(0xFFEF4444),
                            size: isMobile ? 12 : 14,
                          ),
                          Text(
                            'movs',
                            style: TextStyle(
                              fontSize: isMobile ? 10 : 11,
                              color: isDark
                                  ? Colors.white60
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
