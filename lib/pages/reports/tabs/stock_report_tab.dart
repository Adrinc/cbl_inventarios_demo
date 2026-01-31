import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:inventarios_demo/widgets/stock_report_card.dart';

class StockReportTab extends StatefulWidget {
  const StockReportTab({super.key});

  @override
  State<StockReportTab> createState() => _StockReportTabState();
}

class _StockReportTabState extends State<StockReportTab> {
  PlutoGridStateManager? _stateManager;

  final List<Map<String, dynamic>> _products = [
    {
      'sku': 'LAP-101',
      'name': 'Laptop Dell XPS 15',
      'category': 'Electrónica',
      'stock': 145,
      'price': 18500.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'MON-201',
      'name': 'Monitor Samsung 27"',
      'category': 'Electrónica',
      'stock': 78,
      'price': 4200.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'TEC-301',
      'name': 'Teclado Logitech K120',
      'category': 'Electrónica',
      'stock': 220,
      'price': 350.00,
      'warehouse': 'Almacén Norte'
    },
    {
      'sku': 'MOU-401',
      'name': 'Mouse Inalámbrico',
      'category': 'Electrónica',
      'stock': 185,
      'price': 280.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'CAB-501',
      'name': 'Cable HDMI 2m',
      'category': 'Accesorios',
      'stock': 420,
      'price': 150.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'USB-601',
      'name': 'Pendrive 32GB',
      'category': 'Accesorios',
      'stock': 95,
      'price': 180.00,
      'warehouse': 'Almacén Sur'
    },
    {
      'sku': 'IMP-701',
      'name': 'Impresora HP LaserJet',
      'category': 'Oficina',
      'stock': 42,
      'price': 8500.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'SIL-801',
      'name': 'Silla Ergonómica',
      'category': 'Mobiliario',
      'stock': 28,
      'price': 3200.00,
      'warehouse': 'Almacén Norte'
    },
  ];

  double get _totalValue =>
      _products.fold(0.0, (sum, p) => sum + (p['stock'] * p['price']));

  PlutoRow _createRow(Map<String, dynamic> product) {
    final totalValue = product['stock'] * product['price'];
    return PlutoRow(
      cells: {
        'category': PlutoCell(value: product['category']),
        'sku': PlutoCell(value: product['sku']),
        'product': PlutoCell(value: product['name']),
        'stock': PlutoCell(value: product['stock']),
        'price': PlutoCell(value: product['price']),
        'total': PlutoCell(value: totalValue),
        'warehouse': PlutoCell(value: product['warehouse']),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 8 : 16),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Valor Total del Inventario',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      Text(
                        NumberFormat.currency(symbol: '\$', decimalDigits: 2)
                            .format(_totalValue),
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF10B981)),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    snackbarKey.currentState?.showSnackBar(
                      const SnackBar(
                        content: Row(
                          children: [
                            Icon(Icons.check_circle_rounded,
                                color: Colors.white),
                            SizedBox(width: 12),
                            Text('Reporte PDF generado exitosamente'),
                          ],
                        ),
                        backgroundColor: Color(0xFF10B981),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 3),
                      ),
                    );
                  },
                  icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                  label: const Text('Exportar PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEF4444),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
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
                        rows: _products.map((p) => _createRow(p)).toList(),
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

  List<PlutoColumn> _getColumns(BuildContext context) {
    return [
      PlutoColumn(
          title: 'Categoría',
          field: 'category',
          type: PlutoColumnType.text(),
          width: 130),
      PlutoColumn(
          title: 'SKU', field: 'sku', type: PlutoColumnType.text(), width: 100),
      PlutoColumn(
          title: 'Producto',
          field: 'product',
          type: PlutoColumnType.text(),
          width: 250),
      PlutoColumn(
        title: 'Stock',
        field: 'stock',
        type: PlutoColumnType.number(),
        width: 100,
        textAlign: PlutoColumnTextAlign.center,
        renderer: (c) => Container(
          alignment: Alignment.center,
          child: Text(c.cell.value.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
      PlutoColumn(
        title: 'Precio Unit.',
        field: 'price',
        type: PlutoColumnType.currency(symbol: '\$'),
        width: 120,
        textAlign: PlutoColumnTextAlign.right,
      ),
      PlutoColumn(
        title: 'Valor Total',
        field: 'total',
        type: PlutoColumnType.currency(symbol: '\$'),
        width: 140,
        textAlign: PlutoColumnTextAlign.right,
        renderer: (c) => Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 8),
          child: Text(
            NumberFormat.currency(symbol: '\$', decimalDigits: 2)
                .format(c.cell.value),
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF10B981)),
          ),
        ),
      ),
      PlutoColumn(
          title: 'Almacén',
          field: 'warehouse',
          type: PlutoColumnType.text(),
          width: 150),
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
    if (_products.isEmpty) {
      return Center(
        child: Text(
          'No hay productos',
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final product = _products[index];
        final row = _createRow(product);
        return StockReportCard(
          row: row,
          onTap: () {},
        );
      },
    );
  }
}
