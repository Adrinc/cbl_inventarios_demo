import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:inventarios_demo/widgets/pluto_grid_wrapper/inventory_grid_config.dart';
import 'package:inventarios_demo/widgets/product_form/product_form_dialog.dart';
import 'package:inventarios_demo/widgets/product_card.dart';
import 'package:intl/intl.dart';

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
    // Mock data - TODO: Replace with InventoryProvider
    _products = [
      {
        'sku': 'ELEC-001',
        'name': 'Laptop HP ProBook 450',
        'category': 'Electrónica',
        'price': 1299.99,
        'stock': 45,
        'warehouse': 'Almacén Central',
        'lastUpdate': '2026-01-28',
        'image': 'images/inventario/laptop_pro_450.webp',
      },
      {
        'sku': 'ELEC-002',
        'name': 'Mouse Logitech MX Master 3',
        'category': 'Electrónica',
        'price': 89.99,
        'stock': 8,
        'warehouse': 'Almacén Norte',
        'lastUpdate': '2026-01-27',
        'image': 'images/inventario/mouse_logitech_masterx.jpg',
      },
      {
        'sku': 'ALIM-001',
        'name': 'Arroz Grano Largo 5kg',
        'category': 'Alimentos',
        'price': 12.50,
        'stock': 234,
        'warehouse': 'Almacén Sur',
        'lastUpdate': '2026-01-29',
        'image': 'images/inventario/arroz.jpg',
      },
      {
        'sku': 'TEXT-001',
        'name': 'Camiseta Básica Algodón',
        'category': 'Textiles',
        'price': 15.99,
        'stock': 0,
        'warehouse': 'Tienda Principal',
        'lastUpdate': '2026-01-25',
        'image': 'images/inventario/camisa_basica.jpg',
      },
      {
        'sku': 'FERR-001',
        'name': 'Martillo Carpintero 500g',
        'category': 'Ferretería',
        'price': 24.99,
        'stock': 67,
        'warehouse': 'Almacén Central',
        'lastUpdate': '2026-01-28',
        'image': 'images/inventario/martillo_carpintero.webp',
      },
      {
        'sku': 'OFIC-001',
        'name': 'Papel Bond A4 500 hojas',
        'category': 'Oficina',
        'price': 5.99,
        'stock': 8,
        'warehouse': 'Almacén Norte',
        'lastUpdate': '2026-01-29',
        'image': 'images/inventario/papel_bond.jpg',
      },
      {
        'sku': 'LIMP-001',
        'name': 'Desinfectante Multiusos 1L',
        'category': 'Limpieza',
        'price': 8.50,
        'stock': 145,
        'warehouse': 'Almacén Sur',
        'lastUpdate': '2026-01-27',
        'image': 'images/inventario/desinfectante_pinol.webp',
      },
      {
        'sku': 'FARM-001',
        'name': 'Paracetamol 500mg x 100',
        'category': 'Farmacia',
        'price': 12.99,
        'stock': 3,
        'warehouse': 'Tienda Principal',
        'lastUpdate': '2026-01-26',
        'image': 'images/inventario/paracetamol.webp',
      },
      {
        'sku': 'JUEG-001',
        'name': 'Rompecabezas 1000 piezas',
        'category': 'Juguetes',
        'price': 34.99,
        'stock': 23,
        'warehouse': 'Almacén Central',
        'lastUpdate': '2026-01-28',
        'image': 'images/inventario/rompecabezas.jpg',
      },
      {
        'sku': 'ELEC-003',
        'name': 'Teclado Mecánico RGB',
        'category': 'Electrónica',
        'price': 149.99,
        'stock': 15,
        'warehouse': 'Almacén Norte',
        'lastUpdate': '2026-01-29',
        'image': 'images/inventario/teclado_rgb.jpg',
      },
      {
        'sku': 'ELEC-004',
        'name': 'Monitor Samsung 27" 4K',
        'category': 'Electrónica',
        'price': 399.99,
        'stock': 0,
        'warehouse': 'Almacén Central',
        'lastUpdate': '2026-01-24',
        'image': 'images/inventario/monitor_samsung.jpg',
      },
      {
        'sku': 'ALIM-002',
        'name': 'Aceite de Oliva Extra Virgen 1L',
        'category': 'Alimentos',
        'price': 18.99,
        'stock': 89,
        'warehouse': 'Almacén Sur',
        'lastUpdate': '2026-01-28',
        'image': 'images/inventario/aceite_oliva.webp',
      },
      {
        'sku': 'TEXT-002',
        'name': 'Jeans Mezclilla Azul',
        'category': 'Textiles',
        'price': 45.99,
        'stock': 34,
        'warehouse': 'Tienda Principal',
        'lastUpdate': '2026-01-27',
        'image': 'images/inventario/pantalon_mezclilla_azul.webp',
      },
      {
        'sku': 'FERR-002',
        'name': 'Taladro Inalámbrico 18V',
        'category': 'Ferretería',
        'price': 189.99,
        'stock': 12,
        'warehouse': 'Almacén Central',
        'lastUpdate': '2026-01-29',
        'image': 'images/inventario/taladro_inalambrico.jpg',
      },
      {
        'sku': 'OFIC-002',
        'name': 'Engrapadora Metálica',
        'category': 'Oficina',
        'price': 12.99,
        'stock': 56,
        'warehouse': 'Almacén Norte',
        'lastUpdate': '2026-01-28',
        'image': 'images/inventario/engrapadora_metalica.webp',
      },
    ];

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
    // Calcular nivel de stock para el badge
    final stock = product['stock'] as int;
    String stockLevel = 'Óptimo';
    if (stock == 0) {
      stockLevel = 'Sin Stock';
    } else if (stock < 10) {
      stockLevel = 'Crítico';
    } else if (stock < 30) {
      stockLevel = 'Bajo';
    }

    return PlutoRow(
      cells: {
        'image': PlutoCell(value: product['image'] ?? ''),
        'sku': PlutoCell(value: product['sku']),
        'name': PlutoCell(value: product['name']),
        'category': PlutoCell(value: product['category']),
        'price': PlutoCell(value: product['price']),
        'stock': PlutoCell(value: product['stock']),
        'level': PlutoCell(value: stockLevel),
        'warehouse': PlutoCell(value: product['warehouse']),
        'lastUpdate': PlutoCell(value: _formatDate(product['lastUpdate'])),
        'actions': PlutoCell(
          value: _buildActionButtons(product),
        ),
      },
    );
  }

  Widget _buildActionButtons(Map<String, dynamic> product) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.edit_rounded, size: 18),
          color: const Color(0xFF3B82F6),
          onPressed: () => _showProductDialog(product: product),
          tooltip: 'Editar',
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 32,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.delete_rounded, size: 18),
          color: const Color(0xFFEF4444),
          onPressed: () => _confirmDelete(product),
          tooltip: 'Eliminar',
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 32,
          ),
        ),
      ],
    );
  }

  String _formatDate(String date) {
    try {
      final dateTime = DateTime.parse(date);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return date;
    }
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
                      _buildFilterChip('Todos'),
                      _buildFilterChip('Stock Normal'),
                      _buildFilterChip('Stock Bajo'),
                      _buildFilterChip('Sin Stock'),
                      const SizedBox(width: 8),
                      Container(
                        width: 1,
                        height: 24,
                        color: isDark ? Colors.white10 : Colors.grey.shade300,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip('Electrónica'),
                      _buildFilterChip('Alimentos'),
                      _buildFilterChip('Textiles'),
                      _buildFilterChip('Ferretería'),
                      _buildFilterChip('Oficina'),
                      _buildFilterChip('Limpieza'),
                      _buildFilterChip('Farmacia'),
                      _buildFilterChip('Juguetes'),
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

  Widget _buildFilterChip(String label) {
    final isSelected = _currentFilter == label;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _currentFilter = selected ? label : 'Todos';
            _applyFilters();
          });
        },
        labelStyle: TextStyle(
          color: isSelected
              ? Colors.white
              : (isDark ? Colors.white70 : Colors.grey.shade700),
          fontSize: 13,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
        backgroundColor:
            isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
        selectedColor: const Color(0xFF3B82F6),
        checkmarkColor: Colors.white,
        side: BorderSide(
          color: isSelected
              ? const Color(0xFF3B82F6)
              : (isDark ? Colors.white10 : Colors.grey.shade300),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
            _showSuccessMessage('Producto creado exitosamente');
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
            _showSuccessMessage('Producto actualizado exitosamente');
          }
        },
      ),
    );
  }

  Widget _buildMobileCardList() {
    if (_filteredRows.isEmpty) {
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
      itemCount: _filteredRows.length,
      itemBuilder: (context, index) {
        final row = _filteredRows[index];
        return ProductCard(
          row: row,
          onEdit: () {
            final sku = row.cells['sku']?.value as String?;
            if (sku != null) {
              final product = _products.firstWhere((p) => p['sku'] == sku);
              _showProductDialog(product: product);
            }
          },
          onDelete: () {
            final sku = row.cells['sku']?.value as String?;
            if (sku != null) {
              final product = _products.firstWhere((p) => p['sku'] == sku);
              _confirmDelete(product);
            }
          },
        );
      },
    );
  }

  void _confirmDelete(Map<String, dynamic> product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        title: Row(
          children: [
            const Icon(
              Icons.warning_rounded,
              color: Color(0xFFEF4444),
              size: 28,
            ),
            const SizedBox(width: 12),
            const Text('Confirmar Eliminación'),
          ],
        ),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${product['name']}"?\n\nEsta acción no se puede deshacer.',
          style: TextStyle(
            color: isDark ? Colors.white70 : Colors.grey.shade700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _products.removeWhere((p) => p['sku'] == product['sku']);
                _applyFilters();
              });
              Navigator.pop(context);
              _showSuccessMessage('Producto eliminado exitosamente');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  void _exportToExcel() {
    _showSuccessMessage(
        'Exportando ${_filteredRows.length} productos a Excel...');
  }

  void _showSuccessMessage(String message) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

