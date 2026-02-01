import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'dart:typed_data';

class InventoryGridConfig {
  static List<PlutoColumn> getColumns(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      // 📷 NUEVA COLUMNA DE IMAGEN
      PlutoColumn(
        title: 'Imagen',
        field: 'image',
        type: PlutoColumnType.text(),
        width: 80,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.start,
        renderer: (rendererContext) {
          final imagePath = rendererContext.cell.value.toString();
          final imageBytes =
              rendererContext.row.cells['imageBytes']?.value as Uint8List?;

          return Container(
            padding: const EdgeInsets.all(4),
            alignment: Alignment.center,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: imageBytes != null
                  ? Image.memory(
                      imageBytes,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.image_not_supported_rounded,
                            color: Color(0xFF3B82F6),
                            size: 24,
                          ),
                        );
                      },
                    )
                  : imagePath.isNotEmpty
                      ? Image.asset(
                          imagePath,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: const Color(0xFF3B82F6).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.image_not_supported_rounded,
                                color: Color(0xFF3B82F6),
                                size: 24,
                              ),
                            );
                          },
                        )
                      : Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.inventory_2_rounded,
                            color: Color(0xFF3B82F6),
                            size: 24,
                          ),
                        ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'SKU',
        field: 'sku',
        type: PlutoColumnType.text(),
        width: 120,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.start,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              rendererContext.cell.value.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF3B82F6),
                fontSize: 13,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Producto',
        field: 'name',
        type: PlutoColumnType.text(),
        width: 250,
        enableEditingMode: false,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              rendererContext.cell.value.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Categoría',
        field: 'category',
        type: PlutoColumnType.text(),
        width: 140,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final category = rendererContext.cell.value.toString();
          final color = _getCategoryColor(category);

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: color.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Precio',
        field: 'price',
        type: PlutoColumnType.currency(
          symbol: '\$',
          decimalDigits: 2,
        ),
        width: 110,
        enableEditingMode: false,
        textAlign: PlutoColumnTextAlign.right,
        titleTextAlign: PlutoColumnTextAlign.right,
      ),
      PlutoColumn(
        title: 'Stock',
        field: 'stock',
        type: PlutoColumnType.number(),
        width: 90,
        enableEditingMode: false,
        textAlign: PlutoColumnTextAlign.center,
        titleTextAlign: PlutoColumnTextAlign.center,
        renderer: (rendererContext) {
          final stock = rendererContext.cell.value as int;
          return Container(
            alignment: Alignment.center,
            child: Text(
              stock.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.grey.shade900,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Nivel',
        field: 'level',
        type: PlutoColumnType.text(),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          // Obtener el valor del stock para calcular el badge
          final stock = rendererContext.row.cells['stock']?.value as int? ?? 0;

          return Container(
            alignment: Alignment.center,
            child: _StockBadgeRenderer(stock: stock),
          );
        },
      ),
      PlutoColumn(
        title: 'Almacén',
        field: 'warehouse',
        type: PlutoColumnType.text(),
        width: 180,
        enableEditingMode: false,
      ),
      PlutoColumn(
        title: 'Última Act.',
        field: 'lastUpdate',
        type: PlutoColumnType.date(),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.center,
            child: Text(
              rendererContext.cell.value.toString(),
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white70 : Colors.grey.shade600,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 120,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.end,
        renderer: (rendererContext) {
          // Actions will be implemented in the page
          return Container(
            alignment: Alignment.center,
            child: rendererContext.cell.value,
          );
        },
      ),
    ];
  }

  static PlutoGridConfiguration getConfiguration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PlutoGridConfiguration(
      style: PlutoGridStyleConfig(
        gridBackgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        rowColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        oddRowColor: isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
        activatedColor: const Color(0xFF3B82F6).withOpacity(0.1),
        checkedColor: const Color(0xFF10B981).withOpacity(0.1),
        cellColorInEditState: const Color(0xFF3B82F6).withOpacity(0.1),
        cellColorInReadOnlyState:
            isDark ? const Color(0xFF374151) : const Color(0xFFF3F4F6),
        // Header
        columnTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.grey.shade900,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
        columnHeight: 50,
        columnFilterHeight: 42,
        gridBorderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        borderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        activatedBorderColor: const Color(0xFF3B82F6),
        inactivatedBorderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        iconColor: isDark ? Colors.white70 : Colors.grey.shade700,
        disabledIconColor: isDark ? Colors.white30 : Colors.grey.shade400,
        menuBackgroundColor: isDark ? const Color(0xFF374151) : Colors.white,
        gridBorderRadius: BorderRadius.circular(16),
        // Rows
        defaultCellPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        defaultColumnTitlePadding: const EdgeInsets.symmetric(horizontal: 8),
        cellTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.grey.shade900,
          fontSize: 13,
        ),
        rowHeight: 60,
      ),
      columnSize: PlutoGridColumnSizeConfig(
        autoSizeMode: PlutoAutoSizeMode.equal, // ✨ AUTO-EXPANSIÓN ACTIVADA
        resizeMode: PlutoResizeMode.normal,
      ),
      columnFilter: PlutoGridColumnFilterConfig(
        filters: const [
          ...FilterHelper.defaultFilters,
        ],
        resolveDefaultColumnFilter: (column, resolver) {
          if (column.field == 'category') {
            return resolver<PlutoFilterTypeContains>() as PlutoFilterType;
          } else if (column.field == 'stock') {
            return resolver<PlutoFilterTypeGreaterThan>() as PlutoFilterType;
          }
          return resolver<PlutoFilterTypeContains>() as PlutoFilterType;
        },
      ),
      scrollbar: PlutoGridScrollbarConfig(
        isAlwaysShown: false,
        scrollbarThickness: 8,
        scrollbarThicknessWhileDragging: 10,
        scrollbarRadius: const Radius.circular(10),
      ),
    );
  }

  static Color _getCategoryColor(String category) {
    final colors = {
      'Electrónica': const Color(0xFF3B82F6),
      'Alimentos': const Color(0xFF10B981),
      'Textiles': const Color(0xFFF59E0B),
      'Ferretería': const Color(0xFF8B5CF6),
      'Oficina': const Color(0xFFEF4444),
      'Limpieza': const Color(0xFF06B6D4),
      'Farmacia': const Color(0xFFEC4899),
      'Juguetes': const Color(0xFF14B8A6),
    };
    return colors[category] ?? const Color(0xFF6B7280);
  }
}

// Widget auxiliar para renderizar el StockBadge en PlutoGrid
class _StockBadgeRenderer extends StatelessWidget {
  final int stock;

  const _StockBadgeRenderer({required this.stock});

  Color _getStockColor() {
    if (stock == 0) {
      return const Color(0xFFEF4444); // Rojo
    } else if (stock < 10) {
      return const Color(0xFFEF4444); // Rojo
    } else if (stock < 30) {
      return const Color(0xFFF59E0B); // Naranja
    } else {
      return const Color(0xFF10B981); // Verde
    }
  }

  String _getStockLabel() {
    if (stock == 0) {
      return 'Sin Stock';
    } else if (stock < 10) {
      return 'Crítico';
    } else if (stock < 30) {
      return 'Bajo';
    } else {
      return 'Óptimo';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStockColor();
    final label = _getStockLabel();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color,
          width: 1.5,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
