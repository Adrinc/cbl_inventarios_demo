import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:inventarios_demo/widgets/movement_type_badge.dart';
import 'package:inventarios_demo/widgets/movement_card.dart';

class MovementsReportTab extends StatefulWidget {
  const MovementsReportTab({super.key});

  @override
  State<MovementsReportTab> createState() => _MovementsReportTabState();
}

class _MovementsReportTabState extends State<MovementsReportTab> {
  PlutoGridStateManager? _stateManager;
  DateTimeRange? _dateRange;

  // Mock data
  final List<Map<String, dynamic>> _movements = [
    {
      'date': DateTime(2026, 1, 29, 10, 30),
      'type': 'Entrada',
      'product': 'LAP-101 - Laptop Dell XPS 15',
      'quantity': 50,
      'reference': 'PO-2026-045',
      'user': 'Carlos Ruiz'
    },
    {
      'date': DateTime(2026, 1, 29, 9, 15),
      'type': 'Salida',
      'product': 'MON-201 - Monitor Samsung 27"',
      'quantity': 15,
      'reference': 'ORD-2026-123',
      'user': 'Ana García'
    },
    {
      'date': DateTime(2026, 1, 29, 8, 45),
      'type': 'Transferencia',
      'product': 'TEC-301 - Teclado Logitech K120',
      'quantity': 30,
      'reference': 'TRF-2026-008',
      'user': 'Luis Martínez'
    },
    {
      'date': DateTime(2026, 1, 28, 16, 20),
      'type': 'Devolución',
      'product': 'MOU-401 - Mouse Inalámbrico',
      'quantity': 5,
      'reference': 'DEV-2026-012',
      'user': 'María López'
    },
    {
      'date': DateTime(2026, 1, 28, 14, 30),
      'type': 'Ajuste',
      'product': 'CAB-501 - Cable HDMI 2m',
      'quantity': 120,
      'reference': 'ADJ-2026-003',
      'user': 'Pedro Gómez'
    },
    {
      'date': DateTime(2026, 1, 28, 11, 0),
      'type': 'Merma',
      'product': 'USB-601 - Pendrive 32GB',
      'quantity': 8,
      'reference': 'MER-2026-001',
      'user': 'Sofia Torres'
    },
    {
      'date': DateTime(2026, 1, 27, 15, 45),
      'type': 'Entrada',
      'product': 'IMP-701 - Impresora HP LaserJet',
      'quantity': 20,
      'reference': 'PO-2026-044',
      'user': 'Carlos Ruiz'
    },
    {
      'date': DateTime(2026, 1, 27, 13, 20),
      'type': 'Salida',
      'product': 'LAP-101 - Laptop Dell XPS 15',
      'quantity': 12,
      'reference': 'ORD-2026-119',
      'user': 'Ana García'
    },
  ];

  List<Map<String, dynamic>> _filteredMovements = [];

  @override
  void initState() {
    super.initState();
    _filteredMovements = List.from(_movements);
  }

  void _applyFilters() {
    setState(() {
      _filteredMovements = _movements.where((m) {
        if (_dateRange != null) {
          final date = m['date'] as DateTime;
          if (date.isBefore(_dateRange!.start) ||
              date.isAfter(_dateRange!.end.add(const Duration(days: 1)))) {
            return false;
          }
        }
        return true;
      }).toList();

      if (_stateManager != null) {
        _stateManager!.removeAllRows();
        _stateManager!
            .appendRows(_filteredMovements.map((m) => _createRow(m)).toList());
      }
    });
  }

  PlutoRow _createRow(Map<String, dynamic> movement) {
    final date = movement['date'] as DateTime;

    return PlutoRow(
      cells: {
        'date': PlutoCell(value: DateFormat('dd/MM/yyyy HH:mm').format(date)),
        'time': PlutoCell(value: DateFormat('HH:mm').format(date)),
        'type': PlutoCell(value: movement['type'] as String),
        'product': PlutoCell(value: movement['product']),
        'quantity': PlutoCell(value: movement['quantity']),
        'origin': PlutoCell(value: ''),
        'destination': PlutoCell(value: ''),
        'reference': PlutoCell(value: movement['reference']),
        'user': PlutoCell(value: movement['user']),
      },
    );
  }

  int _getTotalEntries() {
    return _filteredMovements
        .where((m) => m['type'] == 'Entrada' || m['type'] == 'Devolución')
        .fold(0, (sum, m) => sum + (m['quantity'] as int));
  }

  int _getTotalExits() {
    return _filteredMovements
        .where((m) => m['type'] == 'Salida' || m['type'] == 'Merma')
        .fold(0, (sum, m) => sum + (m['quantity'] as int));
  }

  int _getBalance() => _getTotalEntries() - _getTotalExits();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 8 : 16),
      child: Column(
        children: [
          // Filters & Actions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDateRangePicker(
                        context: context,
                        firstDate: DateTime(2025),
                        lastDate: DateTime(2027),
                        initialDateRange: _dateRange,
                      );
                      if (picked != null) {
                        setState(() {
                          _dateRange = picked;
                          _applyFilters();
                        });
                      }
                    },
                    icon: const Icon(Icons.calendar_today_rounded, size: 18),
                    label: Text(_dateRange != null
                        ? '${DateFormat('dd/MM').format(_dateRange!.start)} - ${DateFormat('dd/MM').format(_dateRange!.end)}'
                        : 'Seleccionar Período'),
                  ),
                ),
                if (_dateRange != null) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _dateRange = null;
                        _applyFilters();
                      });
                    },
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Limpiar filtro',
                  ),
                ],
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    snackbarKey.currentState?.showSnackBar(
                      SnackBar(
                        content: Text(
                            'Exportando ${_filteredMovements.length} movimientos a Excel...'),
                        backgroundColor: const Color(0xFF10B981),
                      ),
                    );
                  },
                  icon: const Icon(Icons.file_download_rounded, size: 18),
                  label: const Text('Exportar Excel'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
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
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: PlutoGrid(
                        columns: _getColumns(context),
                        rows: _filteredMovements
                            .map((m) => _createRow(m))
                            .toList(),
                        onLoaded: (event) => _stateManager = event.stateManager,
                        configuration: _getConfiguration(context),
                      ),
                    ),
                  ),
          ),

          // Totals
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTotal('Entradas', _getTotalEntries(),
                    const Color(0xFF10B981), Icons.arrow_downward_rounded),
                _buildTotal('Salidas', _getTotalExits(),
                    const Color(0xFFEF4444), Icons.arrow_upward_rounded),
                _buildTotal('Balance', _getBalance(), const Color(0xFF3B82F6),
                    Icons.balance_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotal(String label, int value, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text('$value',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  List<PlutoColumn> _getColumns(BuildContext context) {
    return [
      PlutoColumn(
          title: 'Fecha/Hora',
          field: 'date',
          type: PlutoColumnType.text(),
          width: 150),
      PlutoColumn(
          title: 'Tipo',
          field: 'type',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (c) =>
              Container(alignment: Alignment.center, child: c.cell.value)),
      PlutoColumn(
          title: 'Producto',
          field: 'product',
          type: PlutoColumnType.text(),
          width: 250),
      PlutoColumn(
          title: 'Cantidad',
          field: 'quantity',
          type: PlutoColumnType.number(),
          width: 100,
          textAlign: PlutoColumnTextAlign.center),
      PlutoColumn(
          title: 'Referencia',
          field: 'reference',
          type: PlutoColumnType.text(),
          width: 130),
      PlutoColumn(
          title: 'Usuario',
          field: 'user',
          type: PlutoColumnType.text(),
          width: 120),
    ];
  }

  PlutoGridConfiguration _getConfiguration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return PlutoGridConfiguration(
      style: PlutoGridStyleConfig(
        gridBackgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        rowColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        oddRowColor: isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
      ),
    );
  }

  Widget _buildMobileCardList() {
    if (_filteredMovements.isEmpty) {
      return Center(
        child: Text(
          'No hay movimientos',
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredMovements.length,
      itemBuilder: (context, index) {
        final movement = _filteredMovements[index];
        final row = _createRow(movement);
        return MovementCard(
          row: row,
          onTap: () {},
        );
      },
    );
  }
}
