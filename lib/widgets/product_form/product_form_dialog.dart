import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class ProductFormDialog extends StatefulWidget {
  final Map<String, dynamic>? product;
  final Function(Map<String, dynamic>) onSave;

  const ProductFormDialog({
    super.key,
    this.product,
    required this.onSave,
  });

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _skuController;
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _minStockController;
  late TextEditingController _descriptionController;

  String _selectedCategory = 'Electrónica';
  String _selectedWarehouse = 'Almacén Central';
  String? _selectedImage; // ✨ NUEVA VARIABLE PARA IMAGEN

  // 📷 Imágenes disponibles
  final List<Map<String, String>> _availableImages = [
    {
      'name': 'Laptop HP ProBook',
      'path': './images/inventario/laptop_pro_450.webp'
    },
    {
      'name': 'Mouse Logitech',
      'path': './images/inventario/mouse_logitech_masterx.jpg'
    },
    {
      'name': 'Monitor Samsung',
      'path': './images/inventario/monitor_samsung.jpg'
    },
    {'name': 'Teclado RGB', 'path': './images/inventario/teclado_rgb.jpg'},
    {'name': 'Arroz', 'path': './images/inventario/arroz.jpg'},
    {
      'name': 'Aceite de Oliva',
      'path': './images/inventario/aceite_oliva.webp'
    },
    {
      'name': 'Camiseta Básica',
      'path': './images/inventario/camisa_basica.jpg'
    },
    {
      'name': 'Jeans Mezclilla',
      'path': './images/inventario/pantalon_mezclilla_azul.webp'
    },
    {
      'name': 'Martillo',
      'path': './images/inventario/martillo_carpintero.webp'
    },
    {'name': 'Taladro', 'path': './images/inventario/taladro_inalambrico.jpg'},
    {'name': 'Papel Bond', 'path': './images/inventario/papel_bond.jpg'},
    {
      'name': 'Engrapadora',
      'path': './images/inventario/engrapadora_metalica.webp'
    },
    {
      'name': 'Desinfectante',
      'path': './images/inventario/desinfectante_pinol.webp'
    },
    {'name': 'Paracetamol', 'path': './images/inventario/paracetamol.webp'},
    {'name': 'Rompecabezas', 'path': './images/inventario/rompecabezas.jpg'},
  ];

  final List<String> _categories = [
    'Electrónica',
    'Alimentos',
    'Textiles',
    'Ferretería',
    'Oficina',
    'Limpieza',
    'Farmacia',
    'Juguetes',
  ];

  final List<String> _warehouses = [
    'Almacén Central',
    'Almacén Norte',
    'Almacén Sur',
    'Tienda Principal',
  ];

  @override
  void initState() {
    super.initState();
    final isEditing = widget.product != null;

    _skuController = TextEditingController(
      text: isEditing ? widget.product!['sku'] : '',
    );
    _nameController = TextEditingController(
      text: isEditing ? widget.product!['name'] : '',
    );
    _priceController = TextEditingController(
      text: isEditing ? widget.product!['price'].toString() : '',
    );
    _stockController = TextEditingController(
      text: isEditing ? widget.product!['stock'].toString() : '',
    );
    _minStockController = TextEditingController(
      text:
          isEditing ? (widget.product!['minStock']?.toString() ?? '10') : '10',
    );
    _descriptionController = TextEditingController(
      text: isEditing ? (widget.product!['description'] ?? '') : '',
    );

    if (isEditing) {
      _selectedCategory = widget.product!['category'] ?? 'Electrónica';
      _selectedWarehouse = widget.product!['warehouse'] ?? 'Almacén Central';
      _selectedImage = widget.product!['image']; // ✨ CARGAR IMAGEN EXISTENTE
    }
  }

  @override
  void dispose() {
    _skuController.dispose();
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;
    final isEditing = widget.product != null;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: isMobile ? double.infinity : 600,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
          maxWidth: 600,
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
                  Icon(
                    isEditing ? Icons.edit_rounded : Icons.add_circle_rounded,
                    color: const Color(0xFF3B82F6),
                    size: isMobile ? 24 : 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Producto' : 'Nuevo Producto',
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
                      // SKU
                      _buildTextField(
                        controller: _skuController,
                        label: 'SKU',
                        hint: 'Ej: ELEC-001',
                        icon: Icons.qr_code_rounded,
                        readOnly: isEditing,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'El SKU es requerido';
                          }
                          if (!RegExp(r'^[A-Z]{3,4}-\d{3,4}$')
                              .hasMatch(value)) {
                            return 'Formato: ABC-123';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Nombre
                      _buildTextField(
                        controller: _nameController,
                        label: 'Nombre del Producto',
                        hint: 'Ej: Laptop HP ProBook 450',
                        icon: Icons.inventory_2_rounded,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'El nombre es requerido';
                          }
                          if (value.length < 3) {
                            return 'Mínimo 3 caracteres';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Categoría y Almacén
                      Row(
                        children: [
                          Expanded(
                            child: _buildDropdown(
                              value: _selectedCategory,
                              label: 'Categoría',
                              icon: Icons.category_rounded,
                              items: _categories,
                              onChanged: (value) {
                                setState(() => _selectedCategory = value!);
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDropdown(
                              value: _selectedWarehouse,
                              label: 'Almacén',
                              icon: Icons.warehouse_rounded,
                              items: _warehouses,
                              onChanged: (value) {
                                setState(() => _selectedWarehouse = value!);
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Precio y Stock
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _priceController,
                              label: 'Precio',
                              hint: '0.00',
                              icon: Icons.attach_money_rounded,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d+\.?\d{0,2}'),
                                ),
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'El precio es requerido';
                                }
                                final price = double.tryParse(value);
                                if (price == null || price <= 0) {
                                  return 'Precio inválido';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _stockController,
                              label: 'Stock Actual',
                              hint: '0',
                              icon: Icons.inventory_rounded,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'El stock es requerido';
                                }
                                final stock = int.tryParse(value);
                                if (stock == null || stock < 0) {
                                  return 'Stock inválido';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Stock Mínimo
                      _buildTextField(
                        controller: _minStockController,
                        label: 'Stock Mínimo',
                        hint: '10',
                        icon: Icons.warning_rounded,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'El stock mínimo es requerido';
                          }
                          final minStock = int.tryParse(value);
                          if (minStock == null || minStock < 0) {
                            return 'Stock mínimo inválido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // 📷 SELECTOR DE IMAGEN (NUEVO)
                      _buildImageSelector(isDark),
                      const SizedBox(height: 16),

                      // Descripción
                      _buildTextField(
                        controller: _descriptionController,
                        label: 'Descripción (Opcional)',
                        hint: 'Descripción detallada del producto...',
                        icon: Icons.description_rounded,
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer con botones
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
                    icon: const Icon(Icons.save_rounded, size: 18),
                    label: Text(isEditing ? 'Actualizar' : 'Crear Producto'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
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
    bool readOnly = false,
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
          readOnly: readOnly,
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

  Widget _buildDropdown({
    required String value,
    required String label,
    required IconData icon,
    required List<String> items,
    required void Function(String?) onChanged,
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
        DropdownButtonFormField<String>(
          value: value,
          onChanged: onChanged,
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
      final productData = {
        'sku': _skuController.text,
        'name': _nameController.text,
        'category': _selectedCategory,
        'price': double.parse(_priceController.text),
        'stock': int.parse(_stockController.text),
        'minStock': int.parse(_minStockController.text),
        'warehouse': _selectedWarehouse,
        'description': _descriptionController.text,
        'image': _selectedImage ?? '', // ✨ INCLUIR IMAGEN
        'lastUpdate': DateTime.now().toString(),
      };

      widget.onSave(productData);
      Navigator.pop(context);
    }
  }

  // 📷 NUEVO MÉTODO PARA SELECTOR DE IMAGEN
  Widget _buildImageSelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Imagen del Producto',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.grey.shade900,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            // Vista previa de la imagen
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF3B82F6).withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: _selectedImage != null && _selectedImage!.isNotEmpty
                    ? Image.asset(
                        _selectedImage!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.image_not_supported_rounded,
                            size: 40,
                            color:
                                isDark ? Colors.white38 : Colors.grey.shade400,
                          );
                        },
                      )
                    : Icon(
                        Icons.add_photo_alternate_rounded,
                        size: 40,
                        color: isDark ? Colors.white38 : Colors.grey.shade400,
                      ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _showImagePicker(isDark),
                    icon: const Icon(Icons.photo_library_rounded, size: 18),
                    label: Text(
                      _selectedImage == null
                          ? 'Seleccionar Imagen'
                          : 'Cambiar Imagen',
                      style: const TextStyle(fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  if (_selectedImage != null) ...[
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () {
                        setState(() => _selectedImage = null);
                      },
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('Quitar Imagen',
                          style: TextStyle(fontSize: 12)),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFFEF4444),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 📷 DIÁLOGO PARA SELECCIONAR IMAGEN
  void _showImagePicker(bool isDark) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: 500,
          constraints: const BoxConstraints(maxHeight: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.photo_library_rounded,
                      color: Color(0xFF3B82F6),
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Seleccionar Imagen',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              // Grid de imágenes
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount: _availableImages.length,
                  itemBuilder: (context, index) {
                    final image = _availableImages[index];
                    final isSelected = _selectedImage == image['path'];

                    return InkWell(
                      onTap: () {
                        setState(() => _selectedImage = image['path']);
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF3B82F6)
                                : (isDark
                                    ? Colors.white10
                                    : Colors.grey.shade300),
                            width: isSelected ? 3 : 1.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                image['path']!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: const Color(0xFF3B82F6)
                                        .withOpacity(0.1),
                                    child: const Icon(
                                      Icons.broken_image_rounded,
                                      color: Color(0xFF3B82F6),
                                    ),
                                  );
                                },
                              ),
                              if (isSelected)
                                Container(
                                  color:
                                      const Color(0xFF3B82F6).withOpacity(0.3),
                                  child: const Center(
                                    child: Icon(
                                      Icons.check_circle_rounded,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                  ),
                                ),
                              // Tooltip con nombre
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.7),
                                      ],
                                    ),
                                  ),
                                  child: Text(
                                    image['name']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
