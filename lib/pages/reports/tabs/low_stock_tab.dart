import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:inventarios_demo/widgets/stock_badge.dart';
import 'package:inventarios_demo/widgets/low_stock_card.dart';

class LowStockTab extends StatefulWidget {
  const LowStockTab({super.key});

  @override
  State<LowStockTab> createState() => _LowStockTabState();
}

class _LowStockTabState extends State<LowStockTab> {
  PlutoGridStateManager? _stateManager;

  final List<Map<String, dynamic>> _lowStockProducts = [
    {
      'sku': 'USB-601',
      'name': 'Pendrive 32GB',
      'category': 'Accesorios',
      'stock': 8,
      'minStock': 20,
      'price': 180.00,
      'warehouse': 'Almacén Sur'
    },
    {
      'sku': 'MOU-401',
      'name': 'Mouse Inalámbrico',
      'category': 'Electrónica',
      'stock': 15,
      'minStock': 30,
      'price': 280.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'TEC-301',
      'name': 'Teclado Logitech K120',
      'category': 'Electrónica',
      'stock': 18,
      'minStock': 40,
      'price': 350.00,
      'warehouse': 'Almacén Norte'
    },
    {
      'sku': 'CAB-501',
      'name': 'Cable HDMI 2m',
      'category': 'Accesorios',
      'stock': 12,
      'minStock': 50,
      'price': 150.00,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'IMP-701',
      'name': 'Impresora HP LaserJet',
      'category': 'Oficina',
      'stock': 5,
      'minStock': 15,
      'price': 8500.00,
      'warehouse': 'Almacén Central'
    },
  ];

  PlutoRow _createRow(Map<String, dynamic> product) {
    final reorderQty = product['minStock'] - product['stock'];
    final reorderValue = reorderQty * product['price'];

    return PlutoRow(
      cells: {
        'sku': PlutoCell(value: product['sku']),
        'product': PlutoCell(value: product['name']),
        'category': PlutoCell(value: product['category']),
        'stock': PlutoCell(value: product['stock']),
        'minStock': PlutoCell(value: product['minStock']),
        'level': PlutoCell(value: _buildStockLevel(product['stock'])),
        'reorder': PlutoCell(value: reorderQty),
        'price': PlutoCell(value: product['price']),
        'reorderValue': PlutoCell(value: reorderValue),
        'warehouse': PlutoCell(value: product['warehouse']),
      },
    );
  }

  Widget _buildStockLevel(int stock) {
    return StockBadge(stock: stock, compact: true);
  }

  double get _totalReorderValue {
    return _lowStockProducts.fold(0.0, (sum, p) {
      final reorderQty = p['minStock'] - p['stock'];
      return sum + (reorderQty * p['price']);
    });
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
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isMobile ? 8 : 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.warning_rounded,
                          color: const Color(0xFFF59E0B),
                          size: isMobile ? 20 : 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${_lowStockProducts.length} Productos',
                              style: TextStyle(
                                  fontSize: isMobile ? 11 : 12,
                                  fontWeight: FontWeight.w500),
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Valor: ${NumberFormat.currency(symbol: '\$', decimalDigits: 0).format(_totalReorderValue)}',
                              style: TextStyle(
                                  fontSize: isMobile ? 16 : 18,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFF59E0B)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (isMobile) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor:
                                isDark ? const Color(0xFF1F2937) : Colors.white,
                            title: const Row(
                              children: [
                                Icon(Icons.shopping_cart_rounded,
                                    color: Color(0xFF10B981)),
                                SizedBox(width: 12),
                                Text('Orden de Compra'),
                              ],
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    'Se generarían órdenes de compra para ${_lowStockProducts.length} productos.'),
                                const SizedBox(height: 12),
                                Text(
                                    'Valor total: ${NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(_totalReorderValue)}'),
                                const SizedBox(height: 8),
                                const Text('Esta es una función demo.',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cerrar'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  snackbarKey.currentState?.showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Órdenes de compra generadas (demo)'),
                                      backgroundColor: Color(0xFF10B981),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF10B981),
                                    foregroundColor: Colors.white),
                                child: const Text('Generar'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart_rounded, size: 18),
                      label: const Text('Generar Órdenes'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ] else ...[
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor:
                              isDark ? const Color(0xFF1F2937) : Colors.white,
                          title: const Row(
                            children: [
                              Icon(Icons.shopping_cart_rounded,
                                  color: Color(0xFF10B981)),
                              SizedBox(width: 12),
                              Text('Orden de Compra'),
                            ],
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  'Se generarían órdenes de compra para ${_lowStockProducts.length} productos.'),
                              const SizedBox(height: 12),
                              Text(
                                  'Valor total: ${NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(_totalReorderValue)}'),
                              const SizedBox(height: 8),
                              const Text('Esta es una función demo.',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cerrar'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                snackbarKey.currentState?.showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Órdenes de compra generadas (demo)'),
                                    backgroundColor: Color(0xFF10B981),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF10B981),
                                  foregroundColor: Colors.white),
                              child: const Text('Generar'),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_rounded, size: 18),
                    label: const Text('Generar Órdenes'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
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
                        rows: _lowStockProducts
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

  List<PlutoColumn> _getColumns(BuildContext context) {
    return [
      PlutoColumn(
          title: 'SKU', field: 'sku', type: PlutoColumnType.text(), width: 100),
      PlutoColumn(
          title: 'Producto',
          field: 'product',
          type: PlutoColumnType.text(),
          width: 220),
      PlutoColumn(
          title: 'Categoría',
          field: 'category',
          type: PlutoColumnType.text(),
          width: 120),
      PlutoColumn(
        title: 'Stock',
        field: 'stock',
        type: PlutoColumnType.number(),
        width: 90,
        textAlign: PlutoColumnTextAlign.center,
        renderer: (c) => Container(
          alignment: Alignment.center,
          child: Text(c.cell.value.toString(),
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Color(0xFFEF4444))),
        ),
      ),
      PlutoColumn(
          title: 'Stock Mín.',
          field: 'minStock',
          type: PlutoColumnType.number(),
          width: 100,
          textAlign: PlutoColumnTextAlign.center),
      PlutoColumn(
          title: 'Nivel',
          field: 'level',
          type: PlutoColumnType.text(),
          width: 100,
          renderer: (c) =>
              Container(alignment: Alignment.center, child: c.cell.value)),
      PlutoColumn(
        title: 'Cant. Reorden',
        field: 'reorder',
        type: PlutoColumnType.number(),
        width: 110,
        textAlign: PlutoColumnTextAlign.center,
        renderer: (c) => Container(
          alignment: Alignment.center,
          child: Text(c.cell.value.toString(),
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Color(0xFF10B981))),
        ),
      ),
      PlutoColumn(
          title: 'Precio Unit.',
          field: 'price',
          type: PlutoColumnType.currency(symbol: '\$'),
          width: 110),
      PlutoColumn(
        title: 'Valor Reorden',
        field: 'reorderValue',
        type: PlutoColumnType.currency(symbol: '\$'),
        width: 130,
        renderer: (c) => Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 8),
          child: Text(
            NumberFormat.currency(symbol: '\$', decimalDigits: 2)
                .format(c.cell.value),
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF3B82F6)),
          ),
        ),
      ),
      PlutoColumn(
          title: 'Almacén',
          field: 'warehouse',
          type: PlutoColumnType.text(),
          width: 140),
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
    if (_lowStockProducts.isEmpty) {
      return const Center(
        child: Text('No hay productos con bajo stock',
            style: TextStyle(fontSize: 16, color: Colors.grey)),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: _lowStockProducts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final product = _lowStockProducts[index];
        return LowStockCard(product: product);
      },
    );
  }
}
