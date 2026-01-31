import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';

class MovementsGridConfig {
  static List<PlutoColumn> getColumns(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      PlutoColumn(
        title: 'Imagen',
        field: 'image',
        type: PlutoColumnType.text(),
        width: 80,
        enableEditingMode: false,
        frozen: PlutoColumnFrozen.start,
        renderer: (rendererContext) {
          final imagePath = rendererContext.cell.value.toString();
          return Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey.shade100,
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.shade300,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: imagePath.isNotEmpty
                    ? Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.inventory_2_rounded,
                            size: 24,
                            color:
                                isDark ? Colors.white24 : Colors.grey.shade400,
                          );
                        },
                      )
                    : Icon(
                        Icons.inventory_2_rounded,
                        size: 24,
                        color: isDark ? Colors.white24 : Colors.grey.shade400,
                      ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Fecha',
        field: 'date',
        type: PlutoColumnType.text(),
        width: 180,
        enableEditingMode: false,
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
          final type = rendererContext.cell.value.toString();
          return Container(
            alignment: Alignment.center,
            child: _MovementTypeBadgeRenderer(type: type),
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
          final type =
              rendererContext.row.cells['type']?.value.toString() ?? '';
          Color color = const Color(0xFF3B82F6);

          // Determine color based on movement type
          if (type == 'Entrada' || type == 'Devolución') {
            color = const Color(0xFF10B981);
          } else if (type == 'Salida' || type == 'Merma') {
            color = const Color(0xFFEF4444);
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
}

// Widget auxiliar para renderizar el MovementTypeBadge en PlutoGrid
class _MovementTypeBadgeRenderer extends StatelessWidget {
  final String type;

  const _MovementTypeBadgeRenderer({required this.type});

  Color _getTypeColor() {
    switch (type.toLowerCase()) {
      case 'entrada':
        return const Color(0xFF10B981); // Verde
      case 'salida':
        return const Color(0xFFEF4444); // Rojo
      case 'transferencia':
        return const Color(0xFF3B82F6); // Azul
      case 'devolución':
        return const Color(0xFFF59E0B); // Naranja
      case 'ajuste':
        return const Color(0xFF8B5CF6); // Morado
      case 'merma':
        return const Color(0xFF6B7280); // Gris
      default:
        return const Color(0xFF3B82F6);
    }
  }

  IconData _getTypeIcon() {
    switch (type.toLowerCase()) {
      case 'entrada':
        return Icons.arrow_downward_rounded;
      case 'salida':
        return Icons.arrow_upward_rounded;
      case 'transferencia':
        return Icons.swap_horiz_rounded;
      case 'devolución':
        return Icons.undo_rounded;
      case 'ajuste':
        return Icons.tune_rounded;
      case 'merma':
        return Icons.trending_down_rounded;
      default:
        return Icons.sync_alt_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getTypeColor();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getTypeIcon(),
            size: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            type,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
