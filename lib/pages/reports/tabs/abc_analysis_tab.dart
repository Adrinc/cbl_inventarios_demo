import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/widgets/abc_analysis_card.dart';

class AbcAnalysisTab extends StatefulWidget {
  const AbcAnalysisTab({super.key});

  @override
  State<AbcAnalysisTab> createState() => _AbcAnalysisTabState();
}

class _AbcAnalysisTabState extends State<AbcAnalysisTab> {
  PlutoGridStateManager? _stateManager;

  final List<Map<String, dynamic>> _products = [
    {
      'sku': 'LAP-101',
      'name': 'Laptop Dell XPS 15',
      'stock': 145,
      'price': 18500.00
    },
    {
      'sku': 'IMP-701',
      'name': 'Impresora HP LaserJet',
      'stock': 42,
      'price': 8500.00
    },
    {
      'sku': 'MON-201',
      'name': 'Monitor Samsung 27"',
      'stock': 78,
      'price': 4200.00
    },
    {
      'sku': 'SIL-801',
      'name': 'Silla Ergonómica',
      'stock': 28,
      'price': 3200.00
    },
    {
      'sku': 'TEC-301',
      'name': 'Teclado Logitech K120',
      'stock': 220,
      'price': 350.00
    },
    {
      'sku': 'MOU-401',
      'name': 'Mouse Inalámbrico',
      'stock': 185,
      'price': 280.00
    },
    {'sku': 'USB-601', 'name': 'Pendrive 32GB', 'stock': 95, 'price': 180.00},
    {'sku': 'CAB-501', 'name': 'Cable HDMI 2m', 'stock': 420, 'price': 150.00},
  ];

  late List<Map<String, dynamic>> _analyzedProducts;
  late double _totalValue;

  @override
  void initState() {
    super.initState();
    _calculateABC();
  }

  void _calculateABC() {
    // Calculate total value per product
    final productsWithValue = _products.map((p) {
      final value = p['stock'] * p['price'];
      return {...p, 'value': value};
    }).toList();

    // Sort by value descending
    productsWithValue
        .sort((a, b) => (b['value'] as double).compareTo(a['value'] as double));

    // Calculate total
    _totalValue =
        productsWithValue.fold(0.0, (sum, p) => sum + (p['value'] as double));

    // Calculate cumulative percentage and classify
    double cumulative = 0;
    _analyzedProducts = productsWithValue.map((p) {
      final value = p['value'] as double;
      final percentage = (value / _totalValue) * 100;
      cumulative += percentage;

      String classification;
      if (cumulative <= 80) {
        classification = 'A';
      } else if (cumulative <= 95) {
        classification = 'B';
      } else {
        classification = 'C';
      }

      return {
        ...p,
        'percentage': percentage,
        'cumulative': cumulative,
        'classification': classification,
      };
    }).toList();
  }

  Map<String, dynamic> _getABCSummary() {
    final classA =
        _analyzedProducts.where((p) => p['classification'] == 'A').toList();
    final classB =
        _analyzedProducts.where((p) => p['classification'] == 'B').toList();
    final classC =
        _analyzedProducts.where((p) => p['classification'] == 'C').toList();

    return {
      'A': {
        'count': classA.length,
        'percentage': (classA.length / _analyzedProducts.length * 100),
        'value': classA.fold(0.0, (sum, p) => sum + p['value']),
        'valuePercentage': (classA.fold(0.0, (sum, p) => sum + p['value']) /
            _totalValue *
            100),
      },
      'B': {
        'count': classB.length,
        'percentage': (classB.length / _analyzedProducts.length * 100),
        'value': classB.fold(0.0, (sum, p) => sum + p['value']),
        'valuePercentage': (classB.fold(0.0, (sum, p) => sum + p['value']) /
            _totalValue *
            100),
      },
      'C': {
        'count': classC.length,
        'percentage': (classC.length / _analyzedProducts.length * 100),
        'value': classC.fold(0.0, (sum, p) => sum + p['value']),
        'valuePercentage': (classC.fold(0.0, (sum, p) => sum + p['value']) /
            _totalValue *
            100),
      },
    };
  }

  PlutoRow _createRow(Map<String, dynamic> product) {
    return PlutoRow(
      cells: {
        'classification': PlutoCell(
            value: _buildClassificationBadge(product['classification'])),
        'sku': PlutoCell(value: product['sku']),
        'product': PlutoCell(value: product['name']),
        'stock': PlutoCell(value: product['stock']),
        'price': PlutoCell(value: product['price']),
        'value': PlutoCell(value: product['value']),
        'percentage': PlutoCell(value: product['percentage']),
        'cumulative': PlutoCell(value: product['cumulative']),
      },
    );
  }

  Widget _buildClassificationBadge(String classification) {
    Color color;
    switch (classification) {
      case 'A':
        color = const Color(0xFF10B981);
        break;
      case 'B':
        color = const Color(0xFFF59E0B);
        break;
      default:
        color = const Color(0xFFEF4444);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color),
      ),
      child: Text(
        classification,
        style:
            TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;
    final summary = _getABCSummary();

    return Padding(
      padding: EdgeInsets.all(isMobile ? 8 : 16),
      child: Column(
        children: [
          // Summary Cards
          if (isMobile)
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard('Clase A', summary['A'],
                          const Color(0xFF10B981), isMobile),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildSummaryCard('Clase B', summary['B'],
                          const Color(0xFFF59E0B), isMobile),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildSummaryCard(
                    'Clase C', summary['C'], const Color(0xFFEF4444), isMobile),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                    child: _buildSummaryCard('Clase A', summary['A'],
                        const Color(0xFF10B981), false)),
                const SizedBox(width: 16),
                Expanded(
                    child: _buildSummaryCard('Clase B', summary['B'],
                        const Color(0xFFF59E0B), false)),
                const SizedBox(width: 16),
                Expanded(
                    child: _buildSummaryCard('Clase C', summary['C'],
                        const Color(0xFFEF4444), false)),
              ],
            ),
          const SizedBox(height: 16),

          // Pareto Chart
          if (!isMobile)
            Container(
              height: 280,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1F2937) : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Gráfico de Pareto - Curva ABC',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Expanded(child: _buildParetoChart()),
                ],
              ),
            ),
          if (!isMobile) const SizedBox(height: 16),
          const SizedBox(height: 16),

          // Grid o Cards según tamaño de pantalla
          Expanded(
            child: isMobile
                ? _buildMobileCardList()
                : Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1F2937) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark ? Colors.white10 : Colors.grey.shade200,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: PlutoGrid(
                        columns: _getColumns(context),
                        rows: _analyzedProducts
                            .map((p) => _createRow(p))
                            .toList(),
                        onLoaded: (event) => _stateManager = event.stateManager,
                        configuration: _getConfiguration(context),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
      String title, Map<String, dynamic> data, Color color, bool isMobile) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(isMobile ? 10 : 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 10 : 12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  fontWeight: FontWeight.bold,
                  color: color)),
          SizedBox(height: isMobile ? 6 : 8),
          Text(
              '${data['count']} productos (${data['percentage'].toStringAsFixed(1)}%)',
              style: TextStyle(fontSize: isMobile ? 11 : 12)),
          SizedBox(height: isMobile ? 3 : 4),
          Text(
            NumberFormat.currency(symbol: '\$', decimalDigits: 0)
                .format(data['value']),
            style: TextStyle(
                fontSize: isMobile ? 18 : 20, fontWeight: FontWeight.bold),
          ),
          Text('${data['valuePercentage'].toStringAsFixed(1)}% del valor total',
              style:
                  TextStyle(fontSize: isMobile ? 10 : 11, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildParetoChart() {
    final spots = _analyzedProducts.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value['cumulative']);
    }).toList();

    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true, drawVerticalLine: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) => Text('${value.toInt()}%',
                  style: const TextStyle(fontSize: 10)),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= 0 &&
                    value.toInt() < _analyzedProducts.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(_analyzedProducts[value.toInt()]['sku'],
                        style: const TextStyle(fontSize: 9)),
                  );
                }
                return const Text('');
              },
            ),
          ),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(
            show: true, border: Border.all(color: Colors.grey.shade300)),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: const Color(0xFF8B5CF6),
            barWidth: 3,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
                show: true, color: const Color(0xFF8B5CF6).withOpacity(0.1)),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) {
              return spots.map((spot) {
                final product = _analyzedProducts[spot.x.toInt()];
                return LineTooltipItem(
                  '${product['sku']}\n${spot.y.toStringAsFixed(1)}%',
                  const TextStyle(color: Colors.white, fontSize: 12),
                );
              }).toList();
            },
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
                y: 80,
                color: const Color(0xFF10B981),
                strokeWidth: 2,
                dashArray: [5, 5],
                label: HorizontalLineLabel(
                    show: true, labelResolver: (line) => '80%')),
            HorizontalLine(
                y: 95,
                color: const Color(0xFFF59E0B),
                strokeWidth: 2,
                dashArray: [5, 5],
                label: HorizontalLineLabel(
                    show: true, labelResolver: (line) => '95%')),
          ],
        ),
      ),
    );
  }

  List<PlutoColumn> _getColumns(BuildContext context) {
    return [
      PlutoColumn(
          title: 'Clase',
          field: 'classification',
          type: PlutoColumnType.text(),
          width: 80,
          renderer: (c) =>
              Container(alignment: Alignment.center, child: c.cell.value)),
      PlutoColumn(
          title: 'SKU', field: 'sku', type: PlutoColumnType.text(), width: 100),
      PlutoColumn(
          title: 'Producto',
          field: 'product',
          type: PlutoColumnType.text(),
          width: 220),
      PlutoColumn(
          title: 'Stock',
          field: 'stock',
          type: PlutoColumnType.number(),
          width: 90,
          textAlign: PlutoColumnTextAlign.center),
      PlutoColumn(
          title: 'Precio',
          field: 'price',
          type: PlutoColumnType.currency(symbol: '\$'),
          width: 110),
      PlutoColumn(
          title: 'Valor Total',
          field: 'value',
          type: PlutoColumnType.currency(symbol: '\$'),
          width: 130),
      PlutoColumn(
        title: '% Individual',
        field: 'percentage',
        type: PlutoColumnType.number(),
        width: 110,
        textAlign: PlutoColumnTextAlign.right,
        renderer: (c) => Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 8),
            child: Text('${(c.cell.value as double).toStringAsFixed(2)}%')),
      ),
      PlutoColumn(
        title: '% Acumulado',
        field: 'cumulative',
        type: PlutoColumnType.number(),
        width: 120,
        textAlign: PlutoColumnTextAlign.right,
        renderer: (c) => Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 8),
            child: Text('${(c.cell.value as double).toStringAsFixed(2)}%',
                style: const TextStyle(fontWeight: FontWeight.bold))),
      ),
    ];
  }

  PlutoGridConfiguration _getConfiguration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return PlutoGridConfiguration(
      style: PlutoGridStyleConfig(
        gridBackgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        rowColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        oddRowColor: isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
        gridBorderRadius: BorderRadius.circular(16),
        columnHeight: 50,
        rowHeight: 56,
      ),
      columnSize: PlutoGridColumnSizeConfig(
        autoSizeMode: PlutoAutoSizeMode.equal,
        resizeMode: PlutoResizeMode.normal,
      ),
    );
  }

  Widget _buildMobileCardList() {
    if (_analyzedProducts.isEmpty) {
      return const Center(
        child: Text('No hay productos',
            style: TextStyle(fontSize: 16, color: Colors.grey)),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: _analyzedProducts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final product = _analyzedProducts[index];
        return AbcAnalysisCard(product: product);
      },
    );
  }
}
