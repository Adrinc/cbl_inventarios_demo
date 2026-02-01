import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/data/mock_data.dart';
import 'package:inventarios_demo/widgets/pluto_grid_wrapper/inventory_grid_config.dart';
import 'package:inventarios_demo/widgets/product_form/product_form_dialog.dart';
import 'package:inventarios_demo/pages/inventory/widgets/filter_chip_widget.dart';
import 'package:inventarios_demo/pages/inventory/widgets/action_buttons_widget.dart';
import 'package:inventarios_demo/pages/inventory/widgets/mobile_product_list.dart';
import 'package:inventarios_demo/pages/inventory/widgets/delete_confirmation_dialog.dart';
import 'package:inventarios_demo/pages/inventory/widgets/inventory_helpers.dart';
import 'package:inventarios_demo/pages/inventory/widgets/export_dialog.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  PlutoGridStateManager? stateManager;
  final TextEditingController _searchController = TextEditingController();

  String _currentFilter = 'Todos';
  List<Map<String, dynamic>> _products = [];
  List<PlutoRow> _filteredRows = [];

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    _products = MockInventoryData.getProducts();
    _applyFilters();
  }

  void _applyFilters() {
    List<Map<String, dynamic>> filtered = List.from(_products);

    // Aplicar filtro de categoría/stock
    if (_currentFilter != 'Todos') {
      if (_currentFilter == 'Stock Normal') {
        filtered =
            filtered.where((p) => p['stock'] > stockLowThreshold).toList();
      } else if (_currentFilter == 'Stock Bajo') {
        filtered = filtered
            .where((p) => p['stock'] > 0 && p['stock'] <= stockLowThreshold)
            .toList();
      } else if (_currentFilter == 'Sin Stock') {
        filtered = filtered.where((p) => p['stock'] == 0).toList();
      } else {
        // Filtro por categoría
        filtered =
            filtered.where((p) => p['category'] == _currentFilter).toList();
      }
    }

    // Aplicar búsqueda
    final searchQuery = _searchController.text.toLowerCase();
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((p) {
        return p['sku'].toString().toLowerCase().contains(searchQuery) ||
            p['name'].toString().toLowerCase().contains(searchQuery) ||
            p['category'].toString().toLowerCase().contains(searchQuery);
      }).toList();
    }

    setState(() {
      _filteredRows = filtered.map((product) => _createRow(product)).toList();
    });

    if (stateManager != null) {
      stateManager!.removeAllRows();
      stateManager!.appendRows(_filteredRows);
    }
  }

  PlutoRow _createRow(Map<String, dynamic> product) {
    final stock = product['stock'] as int;
    final stockLevel = InventoryHelpers.getStockLevel(stock);

    return PlutoRow(
      cells: {
        'image': PlutoCell(value: product['image'] ?? ''),
        'imageBytes':
            PlutoCell(value: product['imageBytes']), // Para imágenes subidas
        'sku': PlutoCell(value: product['sku']),
        'name': PlutoCell(value: product['name']),
        'category': PlutoCell(value: product['category']),
        'price': PlutoCell(value: product['price']),
        'stock': PlutoCell(value: product['stock']),
        'level': PlutoCell(value: stockLevel),
        'warehouse': PlutoCell(value: product['warehouse']),
        'lastUpdate': PlutoCell(
            value: InventoryHelpers.formatDate(product['lastUpdate'])),
        'actions': PlutoCell(
          value: ProductActionButtons(
            onEdit: () => _showProductDialog(product: product),
            onDelete: () => _confirmDelete(product),
          ),
        ),
      },
    );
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
            color: isDark ? const Color(0xFF1F2937) : Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título y botones principales
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2_rounded,
                      size: isMobile ? 28 : 32,
                      color: const Color(0xFF3B82F6),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Inventario',
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  isDark ? Colors.white : Colors.grey.shade900,
                            ),
                          ),
                          Text(
                            '${_filteredRows.length} productos',
                            style: TextStyle(
                              fontSize: isMobile ? 12 : 14,
                              color: isDark
                                  ? Colors.white70
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isMobile) ...[
                      OutlinedButton.icon(
                        onPressed: _exportToExcel,
                        icon: const Icon(Icons.download_rounded, size: 18),
                        label: const Text('Exportar'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF10B981),
                          side: const BorderSide(color: Color(0xFF10B981)),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    ElevatedButton.icon(
                      onPressed: () => _showProductDialog(),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(isMobile ? 'Nuevo' : 'Nuevo Producto'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 12 : 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                if (isMobile) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _exportToExcel,
                      icon: const Icon(Icons.download_rounded, size: 18),
                      label: const Text('Exportar a Excel'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF10B981),
                        side: const BorderSide(color: Color(0xFF10B981)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Búsqueda
                TextField(
                  controller: _searchController,
                  onChanged: (value) => _applyFilters(),
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.grey.shade900,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Buscar por SKU, nombre o categoría...',
                    hintStyle: TextStyle(
                      color: isDark ? Colors.white38 : Colors.grey.shade400,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: isDark ? Colors.white60 : Colors.grey.shade600,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              _applyFilters();
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: isDark
                        ? const Color(0xFF374151)
                        : const Color(0xFFF9FAFB),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.white10 : Colors.grey.shade300,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.white10 : Colors.grey.shade300,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: Color(0xFF3B82F6),
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Filtros
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      InventoryFilterChip(
                        label: 'Todos',
                        isSelected: _currentFilter == 'Todos',
                        onTap: () => setState(() {
                          _currentFilter = 'Todos';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Stock Normal',
                        isSelected: _currentFilter == 'Stock Normal',
                        onTap: () => setState(() {
                          _currentFilter = 'Stock Normal';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Stock Bajo',
                        isSelected: _currentFilter == 'Stock Bajo',
                        onTap: () => setState(() {
                          _currentFilter = 'Stock Bajo';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Sin Stock',
                        isSelected: _currentFilter == 'Sin Stock',
                        onTap: () => setState(() {
                          _currentFilter = 'Sin Stock';
                          _applyFilters();
                        }),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 1,
                        height: 24,
                        color: isDark ? Colors.white10 : Colors.grey.shade300,
                      ),
                      const SizedBox(width: 8),
                      InventoryFilterChip(
                        label: 'Electrónica',
                        isSelected: _currentFilter == 'Electrónica',
                        onTap: () => setState(() {
                          _currentFilter = 'Electrónica';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Alimentos',
                        isSelected: _currentFilter == 'Alimentos',
                        onTap: () => setState(() {
                          _currentFilter = 'Alimentos';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Textiles',
                        isSelected: _currentFilter == 'Textiles',
                        onTap: () => setState(() {
                          _currentFilter = 'Textiles';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Ferretería',
                        isSelected: _currentFilter == 'Ferretería',
                        onTap: () => setState(() {
                          _currentFilter = 'Ferretería';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Oficina',
                        isSelected: _currentFilter == 'Oficina',
                        onTap: () => setState(() {
                          _currentFilter = 'Oficina';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Limpieza',
                        isSelected: _currentFilter == 'Limpieza',
                        onTap: () => setState(() {
                          _currentFilter = 'Limpieza';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Farmacia',
                        isSelected: _currentFilter == 'Farmacia',
                        onTap: () => setState(() {
                          _currentFilter = 'Farmacia';
                          _applyFilters();
                        }),
                      ),
                      InventoryFilterChip(
                        label: 'Juguetes',
                        isSelected: _currentFilter == 'Juguetes',
                        onTap: () => setState(() {
                          _currentFilter = 'Juguetes';
                          _applyFilters();
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Grid o Cards según tamaño de pantalla
          Expanded(
            child: Container(
              margin: EdgeInsets.all(isMobile ? 16 : 24),
              decoration: BoxDecoration(
                color: isMobile
                    ? Colors.transparent
                    : (isDark ? const Color(0xFF1F2937) : Colors.white),
                borderRadius: BorderRadius.circular(16),
                border: isMobile
                    ? null
                    : Border.all(
                        color: isDark ? Colors.white10 : Colors.grey.shade200,
                        width: 1.5,
                      ),
                boxShadow: isMobile
                    ? null
                    : [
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
              child: isMobile
                  ? _buildMobileCardList()
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: PlutoGrid(
                        columns: InventoryGridConfig.getColumns(context),
                        rows: _filteredRows,
                        onLoaded: (PlutoGridOnLoadedEvent event) {
                          stateManager = event.stateManager;
                          stateManager!.setShowColumnFilter(true);
                        },
                        configuration:
                            InventoryGridConfig.getConfiguration(context),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProductDialog({Map<String, dynamic>? product}) {
    showDialog(
      context: context,
      builder: (context) => ProductFormDialog(
        product: product,
        onSave: (productData) {
          if (product == null) {
            // Nuevo producto
            setState(() {
              _products.add(productData);
              _applyFilters();
            });
            InventoryHelpers.showSuccessMessage('Producto creado exitosamente');
          } else {
            // Editar producto
            setState(() {
              final index =
                  _products.indexWhere((p) => p['sku'] == product['sku']);
              if (index != -1) {
                _products[index] = productData;
                _applyFilters();
              }
            });
            InventoryHelpers.showSuccessMessage(
                'Producto actualizado exitosamente');
          }
        },
      ),
    );
  }

  Widget _buildMobileCardList() {
    return MobileProductList(
      rows: _filteredRows,
      onEdit: (sku) {
        final product = _products.firstWhere((p) => p['sku'] == sku);
        _showProductDialog(product: product);
      },
      onDelete: (sku) {
        final product = _products.firstWhere((p) => p['sku'] == sku);
        _confirmDelete(product);
      },
    );
  }

  void _confirmDelete(Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (context) => DeleteConfirmationDialog(
        productName: product['name'],
        onConfirm: () {
          setState(() {
            _products.removeWhere((p) => p['sku'] == product['sku']);
            _applyFilters();
          });
          InventoryHelpers.showSuccessMessage(
              'Producto eliminado exitosamente');
        },
      ),
    );
  }

  void _exportToExcel() {
    showDialog(
      context: context,
      builder: (context) => ExportDialog(
        productCount: _filteredRows.length,
      ),
    );
  }
}
