import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:inventarios_demo/widgets/pluto_grid_wrapper/movements_grid_config.dart';
import 'package:inventarios_demo/widgets/movement_type_badge.dart';
import 'package:inventarios_demo/widgets/movement_form/movement_form_dialog.dart';
import 'package:inventarios_demo/widgets/movement_card.dart';

class MovementsPage extends StatefulWidget {
  const MovementsPage({super.key});

  @override
  State<MovementsPage> createState() => _MovementsPageState();
}

class _MovementsPageState extends State<MovementsPage> {
  PlutoGridStateManager? _stateManager;

  // Mock movements data
  final List<Map<String, dynamic>> _movements = [
    {
      'date': DateTime(2026, 1, 29, 10, 30),
      'type': 'Entrada',
      'product': 'LAP-101 - Laptop Dell XPS 15',
      'productSku': 'LAP-101',
      'image': 'images/inventario/laptop_pro_450.webp',
      'quantity': 50,
      'origin': 'Proveedor Externo',
      'destination': 'Almacén Central',
      'user': 'Carlos Ruiz',
      'reference': 'PO-2026-045',
    },
    {
      'date': DateTime(2026, 1, 29, 9, 15),
      'type': 'Salida',
      'product': 'MON-201 - Monitor Samsung 27"',
      'productSku': 'MON-201',
      'image': 'images/inventario/monitor_samsung.jpg',
      'quantity': 15,
      'origin': 'Almacén Central',
      'destination': 'Cliente',
      'user': 'Ana García',
      'reference': 'ORD-2026-123',
    },
    {
      'date': DateTime(2026, 1, 29, 8, 45),
      'type': 'Transferencia',
      'product': 'TEC-301 - Teclado Logitech K120',
      'productSku': 'TEC-301',
      'image': 'images/inventario/teclado_rgb.jpg',
      'quantity': 30,
      'origin': 'Almacén Central',
      'destination': 'Almacén Norte',
      'user': 'Luis Martínez',
      'reference': 'TRF-2026-008',
    },
    {
      'date': DateTime(2026, 1, 28, 16, 20),
      'type': 'Devolución',
      'product': 'MOU-401 - Mouse Inalámbrico',
      'productSku': 'MOU-401',
      'image': 'images/inventario/mouse_logitech_masterx.jpg',
      'quantity': 5,
      'origin': 'Cliente (Devolución)',
      'destination': 'Almacén Central',
      'user': 'María López',
      'reference': 'DEV-2026-012',
    },
    {
      'date': DateTime(2026, 1, 28, 14, 30),
      'type': 'Ajuste',
      'product': 'CAB-501 - Cable HDMI 2m',
      'productSku': 'CAB-501',
      'image': 'images/inventario/teclado_rgb.jpg',
      'quantity': 120,
      'origin': 'Almacén Central',
      'destination': 'Almacén Central',
      'user': 'Pedro Gómez',
      'reference': 'ADJ-2026-003',
    },
    {
      'date': DateTime(2026, 1, 28, 11, 0),
      'type': 'Merma',
      'product': 'USB-601 - Pendrive 32GB',
      'productSku': 'USB-601',
      'image': 'images/inventario/mouse_logitech_masterx.jpg',
      'quantity': 8,
      'origin': 'Almacén Sur',
      'destination': 'Desecho',
      'user': 'Sofia Torres',
      'reference': 'MER-2026-001',
    },
    {
      'date': DateTime(2026, 1, 27, 15, 45),
      'type': 'Entrada',
      'product': 'IMP-701 - Impresora HP LaserJet',
      'productSku': 'IMP-701',
      'image': 'images/inventario/laptop_pro_450.webp',
      'quantity': 20,
      'origin': 'Proveedor Externo',
      'destination': 'Almacén Central',
      'user': 'Carlos Ruiz',
      'reference': 'PO-2026-044',
    },
    {
      'date': DateTime(2026, 1, 27, 13, 20),
      'type': 'Salida',
      'product': 'LAP-101 - Laptop Dell XPS 15',
      'productSku': 'LAP-101',
      'image': 'images/inventario/laptop_pro_450.webp',
      'quantity': 12,
      'origin': 'Almacén Central',
      'destination': 'Cliente',
      'user': 'Ana García',
      'reference': 'ORD-2026-119',
    },
    {
      'date': DateTime(2026, 1, 26, 10, 10),
      'type': 'Transferencia',
      'product': 'MON-201 - Monitor Samsung 27"',
      'productSku': 'MON-201',
      'image': 'images/inventario/monitor_samsung.jpg',
      'quantity': 25,
      'origin': 'Almacén Norte',
      'destination': 'Almacén Sur',
      'user': 'Luis Martínez',
      'reference': 'TRF-2026-007',
    },
    {
      'date': DateTime(2026, 1, 26, 9, 0),
      'type': 'Salida',
      'product': 'TEC-301 - Teclado Logitech K120',
      'productSku': 'TEC-301',
      'image': 'images/inventario/teclado_rgb.jpg',
      'quantity': 40,
      'origin': 'Almacén Central',
      'destination': 'Cliente',
      'user': 'Ana García',
      'reference': 'ORD-2026-115',
    },
  ];

  // Mock products for form
  final List<Map<String, dynamic>> _products = [
    {
      'sku': 'LAP-101',
      'name': 'Laptop Dell XPS 15',
      'stock': 145,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'MON-201',
      'name': 'Monitor Samsung 27"',
      'stock': 78,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'TEC-301',
      'name': 'Teclado Logitech K120',
      'stock': 220,
      'warehouse': 'Almacén Norte'
    },
    {
      'sku': 'MOU-401',
      'name': 'Mouse Inalámbrico',
      'stock': 185,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'CAB-501',
      'name': 'Cable HDMI 2m',
      'stock': 120,
      'warehouse': 'Almacén Central'
    },
    {
      'sku': 'USB-601',
      'name': 'Pendrive 32GB',
      'stock': 95,
      'warehouse': 'Almacén Sur'
    },
    {
      'sku': 'IMP-701',
      'name': 'Impresora HP LaserJet',
      'stock': 42,
      'warehouse': 'Almacén Central'
    },
  ];

  List<Map<String, dynamic>> _filteredMovements = [];
  String? _selectedTypeFilter;
  DateTimeRange? _dateRange;

  @override
  void initState() {
    super.initState();
    _filteredMovements = List.from(_movements);
  }

  void _applyFilters() {
    setState(() {
      _filteredMovements = _movements.where((movement) {
        // Type filter
        if (_selectedTypeFilter != null &&
            movement['type'] != _selectedTypeFilter) {
          return false;
        }

        // Date range filter
        if (_dateRange != null) {
          final movementDate = movement['date'] as DateTime;
          if (movementDate.isBefore(_dateRange!.start) ||
              movementDate
                  .isAfter(_dateRange!.end.add(const Duration(days: 1)))) {
            return false;
          }
        }

        return true;
      }).toList();

      // Rebuild PlutoGrid
      if (_stateManager != null) {
        _stateManager!.removeAllRows();
        _stateManager!.appendRows(
          _filteredMovements.map((movement) => _createRow(movement)).toList(),
        );
      }
    });
  }

  PlutoRow _createRow(Map<String, dynamic> movement) {
    final date = movement['date'] as DateTime;
    final type = movement['type'] as String;

    return PlutoRow(
      cells: {
        'image': PlutoCell(value: movement['image'] ?? ''),
        'date': PlutoCell(
            value: DateFormat('d \'de\' MMMM \'del\' yyyy', 'es').format(date)),
        'time': PlutoCell(value: DateFormat('HH:mm').format(date)),
        'type': PlutoCell(value: type),
        'product': PlutoCell(value: movement['product']),
        'quantity': PlutoCell(value: movement['quantity']),
        'origin': PlutoCell(value: movement['origin']),
        'destination': PlutoCell(value: movement['destination']),
        'user': PlutoCell(value: movement['user']),
        'reference': PlutoCell(value: movement['reference']),
        'actions': PlutoCell(
          value: _buildActionButton(movement),
        ),
      },
    );
  }

  Widget _buildActionButton(Map<String, dynamic> movement) {
    return IconButton(
      icon: const Icon(Icons.visibility_rounded, size: 18),
      color: const Color(0xFF3B82F6),
      onPressed: () => _showMovementDetail(movement),
      tooltip: 'Ver Detalle',
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
    );
  }

  void _showMovementDetail(Map<String, dynamic> movement) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final date = movement['date'] as DateTime;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            const Icon(Icons.info_rounded, color: Color(0xFF3B82F6)),
            const SizedBox(width: 12),
            const Text('Detalle del Movimiento'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow(
                  'Fecha', DateFormat('dd/MM/yyyy HH:mm').format(date)),
              _buildDetailRow('Tipo', movement['type']),
              _buildDetailRow('Producto', movement['product']),
              _buildDetailRow('Cantidad', '${movement['quantity']} unidades'),
              _buildDetailRow('Origen', movement['origin']),
              _buildDetailRow('Destino', movement['destination']),
              _buildDetailRow('Usuario', movement['user']),
              _buildDetailRow('Referencia', movement['reference']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  void _showMovementForm() {
    showDialog(
      context: context,
      builder: (context) => MovementFormDialog(
        products: _products,
        onSave: (movementData) {
          setState(() {
            final product = _products.firstWhere(
              (p) => p['sku'] == movementData['productSku'],
            );

            _movements.insert(0, {
              'date': DateTime.now(),
              'type': movementData['type'],
              'product': '${product['sku']} - ${product['name']}',
              'productSku': movementData['productSku'],
              'quantity': movementData['quantity'],
              'origin': movementData['origin'],
              'destination': movementData['destination'],
              'user': movementData['user'],
              'reference': movementData['reference'],
            });

            _applyFilters();
          });

          snackbarKey.currentState?.showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.white),
                  const SizedBox(width: 12),
                  Text('Movimiento registrado: ${movementData['reference']}'),
                ],
              ),
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _selectDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
      initialDateRange: _dateRange,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF3B82F6),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateRange = picked;
        _applyFilters();
      });
    }
  }

  void _clearDateRange() {
    setState(() {
      _dateRange = null;
      _applyFilters();
    });
  }

  int _getMovementsToday() {
    final today = DateTime.now();
    return _movements.where((m) {
      final date = m['date'] as DateTime;
      return date.year == today.year &&
          date.month == today.month &&
          date.day == today.day;
    }).length;
  }

  int _getMovementsThisWeek() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    return _movements.where((m) {
      final date = m['date'] as DateTime;
      return date.isAfter(weekStart);
    }).length;
  }

  int _getMovementsThisMonth() {
    final now = DateTime.now();
    return _movements.where((m) {
      final date = m['date'] as DateTime;
      return date.year == now.year && date.month == now.month;
    }).length;
  }

  int _getNetBalance() {
    int balance = 0;
    for (var m in _movements) {
      final type = m['type'] as String;
      final qty = m['quantity'] as int;
      if (type == 'Entrada' || type == 'Devolución') {
        balance += qty;
      } else if (type == 'Salida' || type == 'Merma') {
        balance -= qty;
      }
    }
    return balance;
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
                        color: const Color(0xFF3B82F6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.swap_horiz_rounded,
                        color: Color(0xFF3B82F6),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Movimientos de Inventario',
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  isDark ? Colors.white : Colors.grey.shade900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${_filteredMovements.length} movimientos registrados',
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
                    if (!isMobile) ...[
                      ElevatedButton.icon(
                        onPressed: _showMovementForm,
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: const Text('Registrar Movimiento'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                if (isMobile) ...[
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _showMovementForm,
                      icon: const Icon(Icons.add_rounded, size: 20),
                      label: const Text('Registrar Movimiento'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Mini KPIs
                if (isMobile)
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: [
                      _buildMiniKpi('Hoy', _getMovementsToday(),
                          Icons.today_rounded, const Color(0xFF3B82F6)),
                      _buildMiniKpi(
                          'Esta Semana',
                          _getMovementsThisWeek(),
                          Icons.calendar_view_week_rounded,
                          const Color(0xFF10B981)),
                      _buildMiniKpi(
                          'Este Mes',
                          _getMovementsThisMonth(),
                          Icons.calendar_month_rounded,
                          const Color(0xFF8B5CF6)),
                      _buildMiniKpi('Balance Neto', _getNetBalance(),
                          Icons.trending_up_rounded, const Color(0xFFF59E0B)),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(
                          child: _buildMiniKpi('Hoy', _getMovementsToday(),
                              Icons.today_rounded, const Color(0xFF3B82F6))),
                      const SizedBox(width: 16),
                      Expanded(
                          child: _buildMiniKpi(
                              'Esta Semana',
                              _getMovementsThisWeek(),
                              Icons.calendar_view_week_rounded,
                              const Color(0xFF10B981))),
                      const SizedBox(width: 16),
                      Expanded(
                          child: _buildMiniKpi(
                              'Este Mes',
                              _getMovementsThisMonth(),
                              Icons.calendar_month_rounded,
                              const Color(0xFF8B5CF6))),
                      const SizedBox(width: 16),
                      Expanded(
                          child: _buildMiniKpi(
                              'Balance Neto',
                              _getNetBalance(),
                              Icons.trending_up_rounded,
                              const Color(0xFFF59E0B))),
                    ],
                  ),

                const SizedBox(height: 20),

                // Filters
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    // Date Range
                    OutlinedButton.icon(
                      onPressed: _selectDateRange,
                      icon: Icon(
                        _dateRange != null
                            ? Icons.event_rounded
                            : Icons.calendar_today_rounded,
                        size: 18,
                      ),
                      label: Text(
                        _dateRange != null
                            ? '${DateFormat('dd/MM').format(_dateRange!.start)} - ${DateFormat('dd/MM').format(_dateRange!.end)}'
                            : 'Rango de Fechas',
                        style: const TextStyle(fontSize: 13),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _dateRange != null
                            ? const Color(0xFF3B82F6)
                            : (isDark ? Colors.white70 : Colors.grey.shade700),
                        side: BorderSide(
                          color: _dateRange != null
                              ? const Color(0xFF3B82F6)
                              : (isDark
                                  ? Colors.white24
                                  : Colors.grey.shade300),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),

                    if (_dateRange != null)
                      OutlinedButton.icon(
                        onPressed: _clearDateRange,
                        icon: const Icon(Icons.close_rounded, size: 18),
                        label: const Text('Limpiar',
                            style: TextStyle(fontSize: 13)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFEF4444),
                          side: const BorderSide(color: Color(0xFFEF4444)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),

                    const SizedBox(width: 8),

                    // Type filters
                    _buildTypeFilterChip('Todos'),
                    _buildTypeFilterChip('Entrada'),
                    _buildTypeFilterChip('Salida'),
                    _buildTypeFilterChip('Transferencia'),
                    _buildTypeFilterChip('Ajuste'),
                    _buildTypeFilterChip('Merma'),
                    _buildTypeFilterChip('Devolución'),
                  ],
                ),
              ],
            ),
          ),

          // Grid o Cards según tamaño de pantalla
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isMobile ? 8 : 16),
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
                            color: isDark
                                ? Colors.black26
                                : Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: PlutoGrid(
                          columns: MovementsGridConfig.getColumns(context),
                          rows: _filteredMovements
                              .map((movement) => _createRow(movement))
                              .toList(),
                          onLoaded: (PlutoGridOnLoadedEvent event) {
                            _stateManager = event.stateManager;
                          },
                          configuration:
                              MovementsGridConfig.getConfiguration(context),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniKpi(String label, int value, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white60 : Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  value.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeFilterChip(String type) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSelected = _selectedTypeFilter == type ||
        (type == 'Todos' && _selectedTypeFilter == null);

    return FilterChip(
      label: Text(type),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedTypeFilter = type == 'Todos' ? null : type;
          _applyFilters();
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
      labelStyle: TextStyle(
        fontSize: 12,
        color: isSelected
            ? const Color(0xFF3B82F6)
            : (isDark ? Colors.white70 : Colors.grey.shade700),
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  Widget _buildMobileCardList() {
    if (_filteredMovements.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.swap_horiz_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No se encontraron movimientos',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _filteredMovements.length,
      itemBuilder: (context, index) {
        final movement = _filteredMovements[index];
        final row = _createRow(movement);
        return MovementCard(
          row: row,
          onTap: () {
            // Future: Mostrar detalles del movimiento
          },
        );
      },
    );
  }
}
