import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/pages/reports/tabs/movements_report_tab.dart';
import 'package:inventarios_demo/pages/reports/tabs/stock_report_tab.dart';
import 'package:inventarios_demo/pages/reports/tabs/abc_analysis_tab.dart';
import 'package:inventarios_demo/pages/reports/tabs/low_stock_tab.dart';
import 'package:inventarios_demo/pages/reports/tabs/no_movement_tab.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF111827) : const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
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
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assessment_rounded,
                        color: Color(0xFF8B5CF6),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reportes e Informes',
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  isDark ? Colors.white : Colors.grey.shade900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Análisis detallado del inventario',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? Colors.white60
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // TabBar
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF374151)
                        : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    isScrollable: isMobile,
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        color: const Color(0xFF8B5CF6),
                        width: 3,
                      ),
                      insets:
                          EdgeInsets.symmetric(horizontal: isMobile ? 8 : 16),
                    ),
                    labelColor: const Color(0xFF8B5CF6),
                    unselectedLabelColor:
                        isDark ? Colors.white60 : Colors.grey.shade700,
                    labelStyle: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      fontWeight: FontWeight.normal,
                    ),
                    padding: EdgeInsets.all(isMobile ? 8 : 4),
                    labelPadding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 16,
                      vertical: isMobile ? 0 : 0,
                    ),
                    tabs: [
                      Tab(
                        icon: Icon(Icons.swap_horiz_rounded,
                            size: isMobile ? 16 : 18),
                        text: 'Movimientos',
                      ),
                      Tab(
                        icon: Icon(Icons.inventory_2_rounded,
                            size: isMobile ? 16 : 18),
                        text: 'Stock Actual',
                      ),
                      Tab(
                        icon: Icon(Icons.analytics_rounded,
                            size: isMobile ? 16 : 18),
                        text: 'Análisis ABC',
                      ),
                      Tab(
                        icon: Icon(Icons.warning_rounded,
                            size: isMobile ? 16 : 18),
                        text: 'Stock Bajo',
                      ),
                      Tab(
                        icon: Icon(Icons.remove_circle_outline_rounded,
                            size: isMobile ? 16 : 18),
                        text: 'Sin Movimiento',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // TabBarView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                MovementsReportTab(),
                StockReportTab(),
                AbcAnalysisTab(),
                LowStockTab(),
                NoMovementTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
