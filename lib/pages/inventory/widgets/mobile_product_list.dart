import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:inventarios_demo/widgets/product_card.dart';

class MobileProductList extends StatelessWidget {
  final List<PlutoRow> rows;
  final Function(String sku) onEdit;
  final Function(String sku) onDelete;

  const MobileProductList({
    super.key,
    required this.rows,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No se encontraron productos',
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
      itemCount: rows.length,
      itemBuilder: (context, index) {
        final row = rows[index];
        return ProductCard(
          row: row,
          onEdit: () {
            final sku = row.cells['sku']?.value as String?;
            if (sku != null) {
              onEdit(sku);
            }
          },
          onDelete: () {
            final sku = row.cells['sku']?.value as String?;
            if (sku != null) {
              onDelete(sku);
            }
          },
        );
      },
    );
  }
}
