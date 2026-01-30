import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/widgets/movement_type_badge.dart';

class MovementFormDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onSave;
  final List<Map<String, dynamic>> products;

  const MovementFormDialog({
    super.key,
    required this.onSave,
    required this.products,
  });

  @override
  State<MovementFormDialog> createState() => _MovementFormDialogState();
}

class _MovementFormDialogState extends State<MovementFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _quantityController;
  late TextEditingController _referenceController;
  late TextEditingController _observationsController;

  MovementType _selectedType = MovementType.entry;
  String? _selectedProductSku;
  String _selectedOrigin = 'Proveedor Externo';
  String _selectedDestination = 'Almacén Central';

  final List<String> _warehouses = [
    'Almacén Central',
    'Almacén Norte',
    'Almacén Sur',
    'Tienda Principal',
  ];

  final List<String> _externalOrigins = [
    'Proveedor Externo',
    'Cliente (Devolución)',
    'Producción',
    'Otro',
  ];

  final List<String> _externalDestinations = [
    'Cliente',
    'Proveedor (Devolución)',
    'Desecho',
    'Otro',
  ];

  int _currentStock = 0;
  int _stockAfter = 0;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController();
    _referenceController = TextEditingController();
    _observationsController = TextEditingController();

    _quantityController.addListener(_calculateStockAfter);
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _referenceController.dispose();
    _observationsController.dispose();
    super.dispose();
  }

  void _calculateStockAfter() {
    if (_selectedProductSku == null) return;

    final quantity = int.tryParse(_quantityController.text) ?? 0;

    setState(() {
      switch (_selectedType) {
        case MovementType.entry:
        case MovementType.return_:
          _stockAfter = _currentStock + quantity;
          break;
        case MovementType.exit:
        case MovementType.shrinkage:
          _stockAfter = _currentStock - quantity;
          break;
        case MovementType.transfer:
          // En transferencia el stock no cambia en total, solo cambia de ubicación
          _stockAfter = _currentStock;
          break;
        case MovementType.adjustment:
          // En ajuste, la cantidad ingresada es el nuevo stock
          _stockAfter = quantity;
          break;
      }
    });
  }

  void _onProductSelected(String? sku) {
    if (sku == null) return;

    final product = widget.products.firstWhere((p) => p['sku'] == sku);
    setState(() {
      _selectedProductSku = sku;
      _currentStock = product['stock'] as int;
      _selectedOrigin = product['warehouse'] as String;
      _calculateStockAfter();
    });
  }

  void _onTypeChanged(MovementType? type) {
    if (type == null) return;

    setState(() {
      _selectedType = type;

      // Reset origin/destination based on type
      if (type == MovementType.entry) {
        _selectedOrigin = 'Proveedor Externo';
        _selectedDestination = _warehouses[0];
      } else if (type == MovementType.exit) {
        _selectedOrigin = _currentStock > 0
            ? widget.products
                .firstWhere((p) => p['sku'] == _selectedProductSku)['warehouse']
            : _warehouses[0];
        _selectedDestination = 'Cliente';
      } else if (type == MovementType.transfer) {
        _selectedOrigin = _warehouses[0];
        _selectedDestination = _warehouses[1];
      } else if (type == MovementType.return_) {
        _selectedOrigin = 'Cliente (Devolución)';
        _selectedDestination = _warehouses[0];
      } else if (type == MovementType.shrinkage) {
        _selectedOrigin = _warehouses[0];
        _selectedDestination = 'Desecho';
      } else if (type == MovementType.adjustment) {
        _selectedOrigin = _warehouses[0];
        _selectedDestination = _warehouses[0];
      }

      _calculateStockAfter();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: isMobile ? double.infinity : 700,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
          maxWidth: 700,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(isMobile ? 16 : 20),
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.swap_horiz_rounded,
                    color: Color(0xFF3B82F6),
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Registrar Movimiento',
                      style: TextStyle(
                        fontSize: isMobile ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.grey.shade900,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(isMobile ? 16 : 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tipo de Movimiento
                      Text(
                        'Tipo de Movimiento',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : Colors.grey.shade900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: MovementType.values.map((type) {
                          final isSelected = _selectedType == type;
                          return InkWell(
                            onTap: () => _onTypeChanged(type),
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF3B82F6).withOpacity(0.1)
                                    : (isDark
                                        ? const Color(0xFF374151)
                                        : const Color(0xFFF9FAFB)),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF3B82F6)
                                      : (isDark
                                          ? Colors.white10
                                          : Colors.grey.shade300),
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: MovementTypeBadge(
                                type: type,
                                compact: true,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      // Producto
                      _buildDropdown<String>(
                        value: _selectedProductSku,
                        label: 'Producto',
                        hint: 'Selecciona un producto',
                        icon: Icons.inventory_2_rounded,
                        items: widget.products.map((p) {
                          return DropdownMenuItem<String>(
                            value: p['sku'],
                            child: Text('${p['sku']} - ${p['name']}'),
                          );
                        }).toList(),
                        onChanged: _onProductSelected,
                        validator: (value) {
                          if (value == null) {
                            return 'Selecciona un producto';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Stock actual y después
                      if (_selectedProductSku != null) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFF3B82F6).withOpacity(0.2),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Stock Actual',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: isDark
                                            ? Colors.white60
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$_currentStock',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.grey.shade900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: isDark
                                    ? Colors.white38
                                    : Colors.grey.shade400,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Stock Después',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: isDark
                                            ? Colors.white60
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$_stockAfter',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: _stockAfter < 0
                                            ? const Color(0xFFEF4444)
                                            : (_stockAfter > _currentStock
                                                ? const Color(0xFF10B981)
                                                : const Color(0xFF3B82F6)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Cantidad
                      _buildTextField(
                        controller: _quantityController,
                        label: _selectedType == MovementType.adjustment
                            ? 'Nuevo Stock'
                            : 'Cantidad',
                        hint: '0',
                        icon: Icons.pin_rounded,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'La cantidad es requerida';
                          }
                          final quantity = int.tryParse(value);
                          if (quantity == null || quantity <= 0) {
                            return 'Cantidad inválida';
                          }
                          if (_selectedType == MovementType.exit ||
                              _selectedType == MovementType.shrinkage) {
                            if (quantity > _currentStock) {
                              return 'Cantidad mayor al stock disponible';
                            }
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Origen y Destino
                      Row(
                        children: [
                          Expanded(
                            child: _buildOriginDestinationDropdown(
                              isOrigin: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildOriginDestinationDropdown(
                              isOrigin: false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Referencia
                      _buildTextField(
                        controller: _referenceController,
                        label: 'Referencia',
                        hint: 'Ej: ORD-2026-001',
                        icon: Icons.tag_rounded,
                      ),
                      const SizedBox(height: 16),

                      // Observaciones
                      _buildTextField(
                        controller: _observationsController,
                        label: 'Observaciones (Opcional)',
                        hint: 'Notas adicionales...',
                        icon: Icons.notes_rounded,
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer
            Container(
              padding: EdgeInsets.all(isMobile ? 16 : 20),
              decoration: BoxDecoration(
                color:
                    isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancelar',
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.grey.shade700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _handleSave,
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text('Registrar Movimiento'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.grey.shade900,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLines: maxLines,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.grey.shade900,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: isDark ? Colors.white38 : Colors.grey.shade400,
            ),
            prefixIcon: Icon(
              icon,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
              size: 20,
            ),
            filled: true,
            fillColor:
                isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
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
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Color(0xFFEF4444),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required String label,
    required String hint,
    required IconData icon,
    required List<DropdownMenuItem<T>> items,
    required void Function(T?) onChanged,
    String? Function(T?)? validator,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.grey.shade900,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<T>(
          value: value,
          onChanged: onChanged,
          items: items,
          validator: validator,
          hint: Text(hint),
          style: TextStyle(
            color: isDark ? Colors.white : Colors.grey.shade900,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
              size: 20,
            ),
            filled: true,
            fillColor:
                isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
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
              horizontal: 12,
              vertical: 14,
            ),
          ),
          dropdownColor: isDark ? const Color(0xFF374151) : Colors.white,
          isExpanded: true,
        ),
      ],
    );
  }

  Widget _buildOriginDestinationDropdown({required bool isOrigin}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final label = isOrigin ? 'Origen' : 'Destino';
    final icon = isOrigin ? Icons.login_rounded : Icons.logout_rounded;

    List<String> items = [];
    String value = isOrigin ? _selectedOrigin : _selectedDestination;

    // Determine items based on movement type
    if (isOrigin) {
      if (_selectedType == MovementType.entry) {
        items = _externalOrigins;
      } else if (_selectedType == MovementType.return_) {
        items = [
          'Cliente (Devolución)',
          ..._externalOrigins.where((e) => e != 'Cliente (Devolución)')
        ];
      } else {
        items = _warehouses;
      }
    } else {
      if (_selectedType == MovementType.exit) {
        items = _externalDestinations;
      } else if (_selectedType == MovementType.shrinkage) {
        items = [
          'Desecho',
          ..._externalDestinations.where((e) => e != 'Desecho')
        ];
      } else if (_selectedType == MovementType.adjustment) {
        items = _warehouses;
        value = _selectedOrigin; // Same as origin
      } else {
        items = _warehouses;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.grey.shade900,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: items.contains(value) ? value : items.first,
          onChanged: (newValue) {
            setState(() {
              if (isOrigin) {
                _selectedOrigin = newValue!;
              } else {
                _selectedDestination = newValue!;
              }
            });
          },
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          style: TextStyle(
            color: isDark ? Colors.white : Colors.grey.shade900,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
              size: 20,
            ),
            filled: true,
            fillColor:
                isDark ? const Color(0xFF374151) : const Color(0xFFF9FAFB),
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
              horizontal: 12,
              vertical: 14,
            ),
          ),
          dropdownColor: isDark ? const Color(0xFF374151) : Colors.white,
        ),
      ],
    );
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      if (_selectedProductSku == null) {
        return;
      }

      final movementData = {
        'type': getMovementTypeLabel(_selectedType),
        'productSku': _selectedProductSku,
        'quantity': int.parse(_quantityController.text),
        'origin': _selectedOrigin,
        'destination': _selectedDestination,
        'reference': _referenceController.text.isEmpty
            ? 'MOV-${DateTime.now().millisecondsSinceEpoch}'
            : _referenceController.text,
        'observations': _observationsController.text,
        'date': DateTime.now().toString(),
        'user': 'Admin Demo',
      };

      widget.onSave(movementData);
      Navigator.pop(context);
    }
  }
}
