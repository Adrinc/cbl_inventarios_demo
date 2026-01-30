import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/kpi_section.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/inventory_value_chart.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/warehouse_distribution_chart.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/products_by_category_chart.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/entries_vs_exits_chart.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/top_moving_products.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/recent_alerts_widget.dart';
import 'package:inventarios_demo/pages/dashboard/widgets/pending_actions_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < mobileSize;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF111827) : const Color(0xFFF9FAFB),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Panel de Control',
              style: TextStyle(
                fontSize: isMobile ? 24 : 32,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.grey.shade900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Resumen general del inventario',
              style: TextStyle(
                fontSize: isMobile ? 14 : 16,
                color: isDark ? Colors.white70 : Colors.grey.shade600,
              ),
            ),
            SizedBox(height: isMobile ? 20 : 32),

            // KPIs Section
            const KpiSection(),
            SizedBox(height: isMobile ? 20 : 32),

            // Charts Section
            if (isMobile) ...[
              // Mobile: Stacked layout
              const InventoryValueChart(),
              const SizedBox(height: 20),
              const WarehouseDistributionChart(),
              const SizedBox(height: 20),
              const ProductsByCategoryChart(),
              const SizedBox(height: 20),
              const EntriesVsExitsChart(),
            ] else ...[
              // Desktop: 2-column grid for charts
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    flex: 2,
                    child: InventoryValueChart(),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    child: WarehouseDistributionChart(),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: ProductsByCategoryChart(),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    child: EntriesVsExitsChart(),
                  ),
                ],
              ),
            ],
            SizedBox(height: isMobile ? 20 : 32),

            // Info Widgets Section
            if (isMobile) ...[
              // Mobile: Stacked layout
              const TopMovingProducts(),
              const SizedBox(height: 20),
              const RecentAlertsWidget(),
              const SizedBox(height: 20),
              const PendingActionsWidget(),
            ] else ...[
              // Desktop: 3-column grid
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: TopMovingProducts(),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    child: RecentAlertsWidget(),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    child: PendingActionsWidget(),
                  ),
                ],
              ),
            ],

            // Bottom spacing
            SizedBox(height: isMobile ? 20 : 32),
          ],
        ),
      ),
    );
  }
}
