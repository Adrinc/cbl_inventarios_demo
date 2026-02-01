import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/widgets/no_movement_card.dart';

class NoMovementTab extends StatefulWidget {
  const NoMovementTab({super.key});

  @override
  State<NoMovementTab> createState() => _NoMovementTabState();
}

class _NoMovementTabState extends State<NoMovementTab> {
  PlutoGridStateManager? _stateManager;
  int _selectedDays = 90;

  final List<Map<String, dynamic>> _allProducts = [
    {
      'sku': 'AUD-901',
      'name': 'Audífonos Sony WH-1000XM4',
      'category': 'Audio',
      'stock': 42,
      'price': 6500.00,
      'lastMovement': DateTime(2025, 10, 15),
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'WEB-902',
      'name': 'Webcam Logitech C920',
      'category': 'Accesorios',
      'stock': 28,
      'price': 1800.00,
      'lastMovement': DateTime(2025, 9, 20),
      'warehouse': 'Almacén Norte'
    },
    {
      'sku': 'MIC-903',
      'name': 'Micrófono Blue Yeti',
      'category': 'Audio',
      'stock': 15,
      'price': 3200.00,
      'lastMovement': DateTime(2025, 8, 10),
      'warehouse': 'Almacén Sur'
    },
    {
      'sku': 'TAB-904',
      'name': 'Tableta Gráfica Wacom',
      'category': 'Diseño',
      'stock': 8,
      'price': 4500.00,
      'lastMovement': DateTime(2025, 7, 5),
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'DOC-905',
      'name': 'Dock Station USB-C',
      'category': 'Accesorios',
      'stock': 35,
      'price': 2800.00,
      'lastMovement': DateTime(2025, 11, 1),
      'warehouse': 'Almacén Norte'
    },
    {
      'sku': 'LUZ-906',
      'name': 'Ring Light LED',
      'category': 'Iluminación',
      'stock': 22,
      'price': 1200.00,
      'lastMovement': DateTime(2025, 8, 25),
      'warehouse': 'Almacén Central'
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    final now = DateTime.now();
    return _allProducts.where((p) {
      final daysSince = now.difference(p['lastMovement'] as DateTime).inDays;
      return daysSince >= _selectedDays;
    }).toList();
  }

  double get _immobilizedValue {
    return _filteredProducts.fold(
        0.0, (sum, p) => sum + (p['stock'] * p['price']));
  }

  PlutoRow _createRow(Map<String, dynamic> product) {
    final now = DateTime.now();
    final daysSince =
        now.difference(product['lastMovement'] as DateTime).inDays;
    final immobilizedValue = product['stock'] * product['price'];

    return PlutoRow(
      cells: {
        'sku': PlutoCell(value: product['sku']),
        'product': PlutoCell(value: product['name']),
        'category': PlutoCell(value: product['category']),
        'stock': PlutoCell(value: product['stock']),
        'price': PlutoCell(value: product['price']),
        'lastMovement': PlutoCell(
            value: DateFormat('dd/MM/yyyy').format(product['lastMovement'])),
        'daysSince': PlutoCell(value: daysSince),
        'immobilizedValue': PlutoCell(value: immobilizedValue),
        'warehouse': PlutoCell(value: product['warehouse']),
      },
    );
  }

  Color _getDaysColor(int days) {
    if (days >= 180) return const Color(0xFFEF4444);
    if (days >= 90) return const Color(0xFFF59E0B);
    return const Color(0xFF3B82F6);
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
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isMobile ? 8 : 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.remove_circle_outline_rounded,
                          color: const Color(0xFFEF4444),
                          size: isMobile ? 20 : 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              '${_filteredProducts.length} Productos sin Movimiento',
                              style: TextStyle(
                                  fontSize: isMobile ? 11 : 12,
                                  fontWeight: FontWeight.w500),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Valor: ${NumberFormat.currency(symbol: '\$', decimalDigits: 0).format(_immobilizedValue)}',
                              style: TextStyle(
                                  fontSize: isMobile ? 16 : 18,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFEF4444)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Filter chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text('Período: ',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: isMobile ? 12 : 14)),
                    _buildDaysChip(60),
                    _buildDaysChip(90),
                    _buildDaysChip(180),
                  ],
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
                        rows: _filteredProducts
                            .map((p) => _createRow(p))
                            .toList(),
                        onLoaded: (event) => _stateManager = event.stateManager,
                        configuration: _getConfiguration(context),
                      ),
                    ),
                  ),
          ),

          // Legend
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem('60-89 días', const Color(0xFF3B82F6)),
                const SizedBox(width: 24),
                _buildLegendItem('90-179 días', const Color(0xFFF59E0B)),
                const SizedBox(width: 24),
                _buildLegendItem('180+ días', const Color(0xFFEF4444)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaysChip(int days) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSelected = _selectedDays == days;

    return FilterChip(
      label: Text('$days días'),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedDays = days;
        });
      },
      selectedColor: const Color(0xFF3B82F6).withOpacity(0.15),
      checkmarkColor: const Color(0xFF3B82F6),
      backgroundColor:
          isDark ? const Color(0xFF374151) : const Color(0xFFF3F4F6),
      side: BorderSide(
        color: isSelected
            ? const Color(0xFF3B82F6)
            : (isDark ? Colors.white10 : Colors.grey.shade300),
        width: isSelected ? 1.5 : 1,
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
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
          textAlign: PlutoColumnTextAlign.center),
      PlutoColumn(
          title: 'Precio Unit.',
          field: 'price',
          type: PlutoColumnType.currency(symbol: '\$'),
          width: 110),
      PlutoColumn(
        title: 'Último Mov.',
        field: 'lastMovement',
        type: PlutoColumnType.text(),
        width: 120,
        textAlign: PlutoColumnTextAlign.center,
      ),
      PlutoColumn(
        title: 'Días sin Actividad',
        field: 'daysSince',
        type: PlutoColumnType.number(),
        width: 140,
        textAlign: PlutoColumnTextAlign.center,
        renderer: (c) {
          final days = c.cell.value as int;
          return Container(
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getDaysColor(days).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: _getDaysColor(days)),
              ),
              child: Text(
                '$days días',
                style: TextStyle(
                    color: _getDaysColor(days),
                    fontWeight: FontWeight.bold,
                    fontSize: 12),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Valor Inmovilizado',
        field: 'immobilizedValue',
        type: PlutoColumnType.currency(symbol: '\$'),
        width: 150,
        renderer: (c) => Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 8),
          child: Text(
            NumberFormat.currency(symbol: '\$', decimalDigits: 2)
                .format(c.cell.value),
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFFEF4444)),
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
    if (_filteredProducts.isEmpty) {
      return Center(
        child: Text(
          'No hay productos sin movimiento',
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: _filteredProducts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        final now = DateTime.now();
        final daysSince =
            now.difference(product['lastMovement'] as DateTime).inDays;

        return NoMovementCard(
          product: product,
          daysSince: daysSince,
          getDaysColor: _getDaysColor,
        );
      },
    );
  }
}
