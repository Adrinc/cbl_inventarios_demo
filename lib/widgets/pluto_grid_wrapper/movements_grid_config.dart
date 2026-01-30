import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';

class MovementsGridConfig {
  static List<PlutoColumn> getColumns(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      PlutoColumn(
        title: 'Fecha',
        field: 'date',
        type: PlutoColumnType.date(),
        width: 110,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.start,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              rendererContext.cell.value.toString(),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: isDark ? Colors.white : Colors.grey.shade900,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Hora',
        field: 'time',
        type: PlutoColumnType.time(),
        width: 80,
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
        title: 'Tipo',
        field: 'type',
        type: PlutoColumnType.text(),
        width: 130,
        enableEditingMode: false,
        renderer: (rendererContext) {
          // This will be replaced by type badge widget
          return Container(
            alignment: Alignment.center,
            child: rendererContext.cell.value,
          );
        },
      ),
      PlutoColumn(
        title: 'Producto',
        field: 'product',
        type: PlutoColumnType.text(),
        width: 220,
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
        title: 'Cantidad',
        field: 'quantity',
        type: PlutoColumnType.number(),
        width: 90,
        enableEditingMode: false,
        textAlign: PlutoColumnTextAlign.center,
        titleTextAlign: PlutoColumnTextAlign.center,
        renderer: (rendererContext) {
          final quantity = rendererContext.cell.value as int;
          final typeWidget = rendererContext.row.cells['type']?.value;
          Color color = const Color(0xFF3B82F6);

          // Determine color based on movement type
          if (typeWidget != null) {
            final typeText = _extractTypeText(typeWidget);
            if (typeText.contains('Entrada') ||
                typeText.contains('Devolución')) {
              color = const Color(0xFF10B981);
            } else if (typeText.contains('Salida') ||
                typeText.contains('Merma')) {
              color = const Color(0xFFEF4444);
            }
          }

          return Container(
            alignment: Alignment.center,
            child: Text(
              quantity.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: color,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Origen',
        field: 'origin',
        type: PlutoColumnType.text(),
        width: 150,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final value = rendererContext.cell.value.toString();
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white70 : Colors.grey.shade700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Destino',
        field: 'destination',
        type: PlutoColumnType.text(),
        width: 150,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final value = rendererContext.cell.value.toString();
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white70 : Colors.grey.shade700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Usuario',
        field: 'user',
        type: PlutoColumnType.text(),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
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
        title: 'Referencia',
        field: 'reference',
        type: PlutoColumnType.text(),
        width: 130,
        enableEditingMode: false,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              rendererContext.cell.value.toString(),
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'monospace',
                color: isDark ? Colors.white60 : Colors.grey.shade600,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 90,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.end,
        renderer: (rendererContext) {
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
        columnTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.grey.shade900,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
        columnHeight: 50,
        gridBorderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        borderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        activatedBorderColor: const Color(0xFF3B82F6),
        inactivatedBorderColor: isDark ? Colors.white10 : Colors.grey.shade300,
        iconColor: isDark ? Colors.white70 : Colors.grey.shade700,
        disabledIconColor: isDark ? Colors.white30 : Colors.grey.shade400,
        menuBackgroundColor: isDark ? const Color(0xFF374151) : Colors.white,
        gridBorderRadius: BorderRadius.circular(16),
        defaultCellPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        defaultColumnTitlePadding: const EdgeInsets.symmetric(horizontal: 8),
        cellTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.grey.shade900,
          fontSize: 13,
        ),
        rowHeight: 56,
      ),
      columnSize: PlutoGridColumnSizeConfig(
        autoSizeMode: PlutoAutoSizeMode.equal, // ✨ AUTO-EXPANSIÓN
        resizeMode: PlutoResizeMode.normal,
      ),
      columnFilter: PlutoGridColumnFilterConfig(
        filters: const [...FilterHelper.defaultFilters],
        resolveDefaultColumnFilter: (column, resolver) {
          if (column.field == 'type') {
            return resolver<PlutoFilterTypeContains>() as PlutoFilterType;
          } else if (column.field == 'quantity') {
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

  static String _extractTypeText(dynamic widget) {
    if (widget is Widget) {
      return widget.toString();
    }
    return widget.toString();
  }
}
