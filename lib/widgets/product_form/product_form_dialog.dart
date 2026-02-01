import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';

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
  final ImagePicker _imagePicker = ImagePicker();

  late TextEditingController _skuController;
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _minStockController;
  late TextEditingController _descriptionController;

  String _selectedCategory = 'Electrónica';
  String _selectedWarehouse = 'Almacén Central';
  String? _selectedImage;
  Uint8List? _uploadedImageBytes;
  String? _uploadedImageName;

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

      // ✨ Cargar bytes de imagen si es una imagen subida
      if (widget.product!['imageBytes'] != null) {
        _uploadedImageBytes = widget.product!['imageBytes'] as Uint8List;
        // Extraer nombre del archivo si está disponible
        final imagePath = widget.product!['image'] as String?;
        if (imagePath != null && imagePath.startsWith('uploaded:')) {
          _uploadedImageName = imagePath.substring('uploaded:'.length);
        }
      }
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
    final screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 20 : 40,
      ),
      child: Container(
        width: isMobile ? double.infinity : 600,
        constraints: BoxConstraints(
          maxHeight: screenHeight * (isMobile ? 0.95 : 0.9),
          maxWidth: 600,
        ),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F2937) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header fijo
            Container(
              padding: EdgeInsets.all(isMobile ? 12 : 16),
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
                    size: isMobile ? 20 : 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Producto' : 'Nuevo Producto',
                      style: TextStyle(
                        fontSize: isMobile ? 16 : 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.grey.shade900,
                      ),
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.close_rounded,
                      size: isMobile ? 20 : 24,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Form scrollable
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(isMobile ? 12 : 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // === IMAGEN DESTACADA (HERO) - PRIMERO ===
                      _buildImageHeroSection(isDark, isMobile),

                      SizedBox(height: isMobile ? 16 : 24),

                      // === INFORMACIÓN BÁSICA ===
                      _buildFormSection(
                        title: 'Información Básica',
                        icon: Icons.info_outline_rounded,
                        isDark: isDark,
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
                        ],
                      ),

                      SizedBox(height: isMobile ? 12 : 24),

                      // === INVENTARIO Y PRECIOS ===
                      _buildFormSection(
                        title: 'Inventario y Precios',
                        icon: Icons.attach_money_rounded,
                        isDark: isDark,
                        children: [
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
                        ],
                      ),

                      SizedBox(height: isMobile ? 12 : 24),

                      // === INFORMACIÓN ADICIONAL ===
                      _buildFormSection(
                        title: 'Información Adicional',
                        icon: Icons.notes_rounded,
                        isDark: isDark,
                        children: [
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

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            // Footer con botones
            Container(
              padding: EdgeInsets.all(isMobile ? 12 : 16),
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
                  if (!isMobile)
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
                  if (!isMobile) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _handleSave,
                      icon: Icon(Icons.save_rounded, size: isMobile ? 16 : 18),
                      label: Text(
                        isEditing
                            ? 'Actualizar'
                            : (isMobile ? 'Crear' : 'Crear Producto'),
                        style: TextStyle(fontSize: isMobile ? 13 : 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 12 : 20,
                          vertical: isMobile ? 14 : 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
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

  // 🎨 NUEVO: Sección Hero de Imagen (arriba del todo)
  Widget _buildImageHeroSection(bool isDark, bool isMobile) {
    final hasImage = _selectedImage != null || _uploadedImageBytes != null;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF3B82F6).withOpacity(0.08),
            const Color(0xFF8B5CF6).withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 20),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade200,
          width: isMobile ? 1.5 : 2,
        ),
      ),
      child: Column(
        children: [
          // Header con título e instrucciones
          if (!isMobile)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3B82F6).withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_photo_alternate_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Imagen del Producto',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.grey.shade900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hasImage
                              ? 'Imagen seleccionada • Toca para cambiar'
                              : 'Elige una imagen de la galería o sube la tuya',
                          style: TextStyle(
                            fontSize: 13,
                            color:
                                isDark ? Colors.white60 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          // Header compacto para móvil
          if (isMobile)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
              child: Row(
                children: [
                  Icon(
                    Icons.image_rounded,
                    color: const Color(0xFF3B82F6),
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Imagen del Producto',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.grey.shade900,
                    ),
                  ),
                ],
              ),
            ),

          // Área de imagen con preview grande
          Padding(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 8 : 20,
              0,
              isMobile ? 8 : 20,
              isMobile ? 8 : 20,
            ),
            child: InkWell(
              onTap: hasImage
                  ? () => _showImagePicker(isDark)
                  : null, // Solo si hay imagen
              borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
              child: Container(
                height: isMobile ? 200 : 280,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F2937) : Colors.white,
                  borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
                  border: Border.all(
                    color: hasImage
                        ? const Color(0xFF3B82F6).withOpacity(0.4)
                        : isDark
                            ? Colors.white10
                            : Colors.grey.shade300,
                    width: isMobile ? 1.5 : 2,
                  ),
                  boxShadow: hasImage
                      ? [
                          BoxShadow(
                            color: const Color(0xFF3B82F6).withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : null,
                ),
                child: hasImage
                    ? Stack(
                        children: [
                          // Imagen
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: _uploadedImageBytes != null
                                ? Image.memory(
                                    _uploadedImageBytes!,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                                : Image.asset(
                                    _selectedImage!,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return _buildImagePlaceholder(
                                          isDark, isMobile);
                                    },
                                  ),
                          ),

                          // Overlay con controles
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.0),
                                    Colors.black.withOpacity(0.7),
                                  ],
                                  stops: const [0.5, 1.0],
                                ),
                              ),
                            ),
                          ),

                          // Botones de acción (abajo)
                          Positioned(
                            bottom: isMobile ? 8 : 16,
                            left: isMobile ? 8 : 16,
                            right: isMobile ? 8 : 16,
                            child: Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _showImagePicker(isDark),
                                    icon: Icon(Icons.photo_library_rounded,
                                        size: isMobile ? 14 : 18),
                                    label: Text(
                                      'Galería',
                                      style: TextStyle(
                                          fontSize: isMobile ? 11 : 14),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: const Color(0xFF3B82F6),
                                      padding: EdgeInsets.symmetric(
                                          vertical: isMobile ? 8 : 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: isMobile ? 6 : 12),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _pickImageFromDevice(),
                                    icon: Icon(Icons.upload_rounded,
                                        size: isMobile ? 14 : 18),
                                    label: Text(
                                      'Subir',
                                      style: TextStyle(
                                          fontSize: isMobile ? 11 : 14),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF3B82F6),
                                      foregroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                          vertical: isMobile ? 8 : 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: isMobile ? 6 : 12),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: IconButton(
                                    padding: EdgeInsets.all(isMobile ? 6 : 8),
                                    constraints: const BoxConstraints(),
                                    iconSize: isMobile ? 16 : 20,
                                    onPressed: () {
                                      setState(() {
                                        _selectedImage = null;
                                        _uploadedImageBytes = null;
                                        _uploadedImageName = null;
                                      });
                                    },
                                    icon: const Icon(Icons.delete_rounded,
                                        color: Colors.white),
                                    tooltip: 'Eliminar',
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Badge de imagen subida
                          if (_uploadedImageName != null)
                            Positioned(
                              top: 12,
                              left: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.cloud_upload_rounded,
                                        color: Colors.white, size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Imagen subida',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      )
                    : _buildImagePlaceholder(isDark, isMobile),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder mejorado cuando no hay imagen
  Widget _buildImagePlaceholder(bool isDark, bool isMobile) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!isMobile) ...[
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF3B82F6).withOpacity(0.1),
                  const Color(0xFF8B5CF6).withOpacity(0.1),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.add_photo_alternate_rounded,
              size: 64,
              color: isDark ? Colors.white30 : Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Selecciona o sube una imagen',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 20),
        ],

        // Versión compacta para móvil
        if (isMobile) ...[
          Icon(
            Icons.add_photo_alternate_rounded,
            size: 32,
            color: isDark ? Colors.white30 : Colors.grey.shade400,
          ),
          const SizedBox(height: 8),
          Text(
            'Selecciona una imagen',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
        ],

        // Botones para seleccionar
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 40),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showImagePicker(isDark),
                  icon: Icon(Icons.photo_library_rounded,
                      size: isMobile ? 14 : 20),
                  label: Text(
                    isMobile ? 'Galería' : 'Galería Predefinida',
                    style: TextStyle(fontSize: isMobile ? 12 : 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF3B82F6),
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 8 : 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
                      side:
                          const BorderSide(color: Color(0xFF3B82F6), width: 2),
                    ),
                  ),
                ),
              ),
              SizedBox(height: isMobile ? 6 : 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _pickImageFromDevice(),
                  icon:
                      Icon(Icons.upload_file_rounded, size: isMobile ? 14 : 20),
                  label: Text(
                    isMobile ? 'Subir' : 'Subir desde Dispositivo',
                    style: TextStyle(fontSize: isMobile ? 12 : 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 8 : 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOptionChip(String label, IconData icon, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade300,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 14, color: isDark ? Colors.white60 : Colors.grey.shade600),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // 🎨 NUEVO: Sección de formulario con card
  Widget _buildFormSection({
    required String title,
    required IconData icon,
    required bool isDark,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: const Color(0xFF3B82F6),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.grey.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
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
        'image': _uploadedImageBytes != null
            ? 'uploaded:${_uploadedImageName}'
            : _selectedImage ?? '',
        'imageBytes': _uploadedImageBytes, // Para mostrar la imagen subida
        'lastUpdate': DateTime.now().toString(),
      };

      widget.onSave(productData);
      Navigator.pop(context);
    }
  }

  Future<void> _pickImageFromDevice() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _uploadedImageBytes = bytes;
          _uploadedImageName = image.name;
          _selectedImage = null; // Limpiar selección de galería
        });
      }
    } catch (e) {
      // Mostrar error si falla la selección
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_rounded, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text('Error al seleccionar imagen: $e')),
              ],
            ),
            backgroundColor: const Color(0xFFEF4444),
          ),
        );
      }
    }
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
